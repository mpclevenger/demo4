<#
.SYNOPSIS
    Collects Splunk evidence for the assessment of service accounts (non-human identities) for
    exclusion from the Database Change Review population, and fills in the assessment workbook.

.DESCRIPTION
    HOW TO RUN
      Keep in one folder: this script, server_sets.csv (in-scope SQL servers and databases) and your
      copy of SvcAcct_Exclusion_Assessment_TEMPLATE.xlsx. Edit the SETTINGS in the param block below.

      1. .\Collect-SvcAcctExclusionEvidence.ps1 -PopulationSearch
           Prints the population search (and copies it to the clipboard). Nothing is sent to Splunk.
           Paste it into Splunk Web and run it. Paste the screenshot and the account list into the
           Population tab of your workbook, set Account type and Human or non-human for every
           account, then save and close the workbook.
      2. .\Collect-SvcAcctExclusionEvidence.ps1
           For every account marked Non-human: runs the searches, takes the Splunk screenshots and
           adds one tab for the account. The finished workbook is in the new SvcAcctEvidence_ folder.

      If the workbook cannot be built (for example Excel fails), nothing has to be run again in Splunk:
        .\Collect-SvcAcctExclusionEvidence.ps1 -RebuildFrom '<the SvcAcctEvidence_ folder>'
      Every search's text, results and screenshot are saved in the run folder's _working subfolder
      as soon as that search finishes, and they are kept.

      If Windows blocks the script, use: powershell -ExecutionPolicy Bypass -File .\Collect-SvcAcctExclusionEvidence.ps1
      The Splunk token is read from the SPLUNK_TOKEN environment variable; it is never prompted for or logged.
      Sign in to Splunk Web in your browser first. Close anything sensitive: screenshots capture the whole screen.
      Do not touch the keyboard or mouse until the run prints RUN FINISHED (screenshots are automatic).

    WHAT IT DOES
      Searches run one at a time. Per Non-human account:
        Search 1  SQL audit activity (EventCode 33205): the account's changes in the in-scope databases,
                  with the same filters as the population search. Supports criteria 1 and 2.
        Search 2  Windows logons (EventCode 4624) on the in-scope SQL servers, by logon type.
                  Domain and local accounts; a SQL login cannot sign in to Windows. Supports criterion 1.
      Each search is opened in Splunk Web and screenshotted (query, time range, result count). The
      table under each screenshot is the search result as returned, so its row count matches the
      screenshot. The script does not set any criterion status: a person does that in the workbook.
      Nothing is changed in Splunk or on the SQL servers: every call is a read or a search (apart from
      cancelling the script's own search if it times out).
#>
[CmdletBinding()]
param(
    # ===================================== SETTINGS: edit these =====================================
    [datetime]  $StartDate     = '2026-09-01',                               # review period start (inclusive)
    [datetime]  $EndDate       = '2026-11-13',                               # review period end (inclusive)
    [string]    $SplunkBaseUrl = 'https://yourcompany.splunkcloud.com:8089', # Splunk REST API address
    [string]    $SplunkWebUrl  = 'https://yourcompany.splunkcloud.com',      # Splunk address in the browser
    [string]    $WinEventIndex = 'wineventlog',                              # index holding WinEventLog:Security
    [string]    $Workbook      = '',                                         # your filled-in copy of the template
    # ================================ do not edit below this line ===================================
    [switch] $PopulationSearch,
    [string] $RebuildFrom = '',            # a run folder: rebuild its workbook from the saved results, without Splunk
    [string] $ServerSetsCsv = (Join-Path $PSScriptRoot 'server_sets.csv'),
    [string] $OutputRoot = $PSScriptRoot,
    [int]    $JobTimeoutSeconds = 3600,
    [int]    $RequestTimeoutSeconds = 300,
    [int]    $BrowserWaitSeconds = 25,
    [switch] $NoScreenshot
)

$ErrorActionPreference = 'Stop'

# =====================================================================================
# LAYOUT: where the script reads and writes in the workbook. Change only with the template.
# =====================================================================================
$PopHeaderRow   = 45     # Population tab: header row of the accounts table (data starts on the next row)
$PopTabCol      = 6      # Population tab: the Tab column (F)
$LeadFirstRow   = 12     # Leadsheet: first row of the summary table
$PicWidth       = 760    # width of a screenshot on an account tab, in points
$LogonTypeField    = 'logon_type'   # Splunk field holding the logon type on a logon event (4624). Capitals matter.
$InteractiveTypes  = @('2', '7', '10', '11', '12', '13')
$AccountTypes   = @('Domain account', 'Local account', 'SQL login')   # Search 2 runs for every type except SQL login
$Classes        = @('Human', 'Non-human')
# Application names treated as known interactive tools (an indicator for the reviewer, not a verdict).
# The list is printed on every account tab.
$HumanTools     = '(?i)management studio|ssms|sqlcmd|azure data studio|dbeaver|excel|toad|datagrip|powershell|python|linqpad|heidisql'

# =====================================================================================
# [D] REGION: SPLUNK CONNECTION. Change only if your Splunk setup needs it.
# =====================================================================================
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$script:SplunkHeaders = $null

function Connect-Splunk {
    # Token comes from the SPLUNK_TOKEN environment variable (e.g. "Bearer eyJ...").
    # Used as-is if it already starts with "Bearer "; otherwise "Bearer " is added.
    # The token is never printed, logged, or written to any output file.
    $tok = $env:SPLUNK_TOKEN
    if (-not $tok) { throw 'Environment variable SPLUNK_TOKEN is not set. Set it in this PowerShell window, then run again.' }
    $tok = $tok.Trim()
    if ($tok -notmatch '^(?i)bearer\s') { $tok = "Bearer $tok" }
    $script:SplunkHeaders = @{ Authorization = $tok }
}

function Invoke-Splunk {
    # Each request gives up after $RequestTimeoutSeconds (a stalled connection would otherwise wait forever).
    # Reads (GET) are tried up to 3 times, 15 seconds apart. Every other request, including submitting a
    # search, is tried once, so a search is never submitted twice.
    param([string]$Method, [string]$Path, [hashtable]$Body)
    $uri = $SplunkBaseUrl.TrimEnd('/') + $Path
    $p = @{ Method = $Method; Uri = $uri; Headers = $script:SplunkHeaders; UseBasicParsing = $true; TimeoutSec = $RequestTimeoutSeconds }
    if ($Body) { $p.Body = $Body; $p.ContentType = 'application/x-www-form-urlencoded' }
    $tries = if ($Method -eq 'Get') { 3 } else { 1 }
    for ($t = 1; $t -le $tries; $t++) {
        try { return (Invoke-RestMethod @p) }
        catch {
            if ($t -ge $tries) { throw }
            Write-Host ("    Splunk request failed ({0}); retrying in 15 seconds ({1} of {2})" -f $_.Exception.Message, $t, ($tries - 1)) -ForegroundColor Yellow
            Start-Sleep -Seconds 15
        }
    }
}
# ============================ END REGION: SPLUNK CONNECTION ===========================

# ----------------------------------------------------------------------------- helpers
function ConvertTo-SplString([string]$s) {
    # Quoted SPL string literal: escape backslash and double quote.
    '"' + $s.Replace('\', '\\').Replace('"', '\"') + '"'
}
function ConvertTo-SplList([string[]]$items) {
    $items = @($items | Where-Object { $_ } | Select-Object -Unique)
    if ($items.Count -eq 0) { $items = @('__none__') }
    ($items | ForEach-Object { ConvertTo-SplString $_ }) -join ','
}
# Screen capture of all monitors (one monitor is recommended). Built from text at run time so the script still
# loads on machines without System.Drawing (it only runs on Windows).
$shotCode = @'
param($Path)
if (-not ('DpiHelper' -as [type])) {
    Add-Type 'using System.Runtime.InteropServices; public class DpiHelper { [DllImport("user32.dll")] public static extern bool SetProcessDPIAware(); }'
}
[void][DpiHelper]::SetProcessDPIAware()
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$b   = [System.Windows.Forms.SystemInformation]::VirtualScreen
$bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
$g   = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($b.Left, $b.Top, 0, 0, $bmp.Size)
$bmp.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
'@
# Win32 helpers: keep the PC awake, maximize / bring a window to the front, tiny mouse nudge.
if (-not ('EvidenceWin32' -as [type])) {
    Add-Type @'
using System; using System.Runtime.InteropServices;
public static class EvidenceWin32 {
    [DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint esFlags);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern void mouse_event(uint flags, int dx, int dy, uint data, UIntPtr extra);
}
'@
}
# Keeps the display on and stops sleep / screen-saver lock while the script runs (reset at the end).
function Enable-KeepAwake  { try { [EvidenceWin32]::SetThreadExecutionState([uint32]2147483651) -ne 0 } catch { $false } }   # ES_CONTINUOUS|ES_DISPLAY_REQUIRED|ES_SYSTEM_REQUIRED
function Disable-KeepAwake { try { [void][EvidenceWin32]::SetThreadExecutionState([uint32]2147483648) } catch { } }       # ES_CONTINUOUS (back to normal)
# Moves the mouse 1 pixel and back, so an "inactivity" lock policy sees activity. Invisible in practice.
$script:LastNudge = Get-Date
function Invoke-Nudge {
    if (((Get-Date) - $script:LastNudge).TotalSeconds -lt 30) { return }
    try { [EvidenceWin32]::mouse_event(1, 1, 0, 0, [UIntPtr]::Zero); [EvidenceWin32]::mouse_event(1, -1, 0, 0, [UIntPtr]::Zero) } catch { }
    $script:LastNudge = Get-Date
}
function Wait-Seconds([int]$Seconds) {
    for ($i = 0; $i -lt $Seconds; $i++) { Start-Sleep -Seconds 1; Invoke-Nudge }
}

function Save-Screenshot([string]$Path) {
    & ([scriptblock]::Create($shotCode)) $Path
}

# Opens the finished search in Splunk Web and screenshots it: Splunk's own screen showing
# the search text, time range, result count and results, with the taskbar clock.
# Returns the file and whether the Splunk page was confirmed to be in front.
function Save-SplunkScreenshot([string]$Id, [string]$Sid) {
    $url = $SplunkWebUrl.TrimEnd('/') + '/app/search/search?sid=' + [uri]::EscapeDataString($Sid)
    Write-Host "    Opening in Splunk Web: $url"
    Start-Process $url
    # Wait until a browser window titled like Splunk's search page appears, then bring it to the front
    $found = $null
    $deadline = (Get-Date).AddSeconds($BrowserWaitSeconds)
    do {
        Wait-Seconds 2
        $found = Get-Process | Where-Object { $_.MainWindowTitle -like '*Search*Splunk*' } | Select-Object -First 1
    } while (-not $found -and (Get-Date) -lt $deadline)
    $activated = $false
    if ($found) {
        # Maximize (not F11 full screen: the address bar and the taskbar clock stay visible)
        try { [void][EvidenceWin32]::ShowWindow($found.MainWindowHandle, 3); [void][EvidenceWin32]::SetForegroundWindow($found.MainWindowHandle) } catch { }
        try { $activated = (New-Object -ComObject WScript.Shell).AppActivate($found.Id) } catch { }
        Wait-Seconds 6     # let the results finish rendering
    }
    if (-not $activated) {
        Write-Host "    WARNING: could not confirm the Splunk search page was in front (still loading, or sign-in page?). Check this screenshot." -ForegroundColor Yellow
    }
    $file = Join-Path $WorkDir "${Id}_splunk.png"
    Save-Screenshot $file
    Write-Host "    Splunk screenshot taken: ${Id}"
    @{ File = $file; Confirmed = $activated }
}

# Saves everything collected so far (accounts, results, screenshot paths) to _working\RunState.xml.
# Called after every account, so -RebuildFrom can build the workbook later without running Splunk again.
function Save-State {
    try {
        @{ RunId = $RunId; PeriodText = $PeriodText; Hosts = $Hosts; NoScreenshot = [bool]$NoScreenshot; Accounts = $Accounts; Results = $script:Results } |
            Export-Clixml -LiteralPath (Join-Path $WorkDir 'RunState.xml') -Depth 8
    } catch { Write-Host "    WARNING: could not save the run state ($($_.Exception.Message)). The results of this run cannot be rebuilt later." -ForegroundColor Yellow }
}

function Write-Banner([string]$text) {
    Write-Host ('=' * 90) -ForegroundColor Cyan
    Write-Host $text -ForegroundColor Cyan
    Write-Host ('=' * 90) -ForegroundColor Cyan
}

$MaxCount = 500000
$PageSize = 1000          # small pages keep each JSON response well under PowerShell 5.1's size limit

# [R] EVERY SPLUNK SEARCH runs through Invoke-Evidence: send the query, wait until done, fetch every
#     row, check rows = Splunk's count and no warnings, then open the search in Splunk Web and take a
#     screenshot. Returns the rows, Splunk's result count and the screenshot. Throws if the search fails
#     or the results could be incomplete.
function Invoke-Evidence {
    param([string]$Id, [string]$Spl, [string[]]$Columns)

    $started = Get-Date
    Write-Host ''
    Write-Host ("[{0}] {1} starting" -f $started.ToString('yyyy-MM-dd HH:mm:ss zzz'), $Id)

    $job = Invoke-Splunk -Method Post -Path '/services/search/jobs' -Body @{
        search        = $Spl
        earliest_time = $EarliestEpoch
        latest_time   = $LatestEpoch
        exec_mode     = 'normal'
        max_count     = $MaxCount
        output_mode   = 'json'
    }
    $sid = $job.sid
    Write-Host "    SID: $sid"

    # Progress is shown in a progress bar that updates in place. The console only gets a line when the
    # search state changes, plus one line every 5 minutes.
    $deadline = (Get-Date).AddSeconds($JobTimeoutSeconds)
    $lastState = ''; $nextBeat = (Get-Date).AddMinutes(5)
    do {
        Wait-Seconds 5
        $st = (Invoke-Splunk -Method Get -Path "/services/search/jobs/$sid`?output_mode=json").entry[0].content
        $pct = [int]([double]$st.doneProgress * 100)
        $elapsed = (Get-Date) - $started
        Write-Progress -Activity "Splunk search $Id" -Status ("{0}  {1}%  ({2:hh\:mm\:ss} elapsed)" -f $st.dispatchState, $pct, $elapsed) -PercentComplete ([Math]::Min(100, [Math]::Max(0, $pct)))
        if ($st.dispatchState -notin @('DONE', 'FAILED') -and ($st.dispatchState -ne $lastState -or (Get-Date) -ge $nextBeat)) {
            Write-Host ("    {0}  {1}%  ({2:hh\:mm\:ss} elapsed)" -f $st.dispatchState, $pct, $elapsed)
            $lastState = $st.dispatchState; $nextBeat = (Get-Date).AddMinutes(5)
        }
        if ((Get-Date) -gt $deadline) {
            Write-Progress -Activity "Splunk search $Id" -Completed
            try { Invoke-Splunk -Method Delete -Path "/services/search/jobs/$sid" | Out-Null } catch { }   # free the search slot
            throw "$Id timed out after $JobTimeoutSeconds seconds (SID $sid); job cancelled"
        }
    } while ($st.dispatchState -notin @('DONE', 'FAILED'))
    Write-Progress -Activity "Splunk search $Id" -Completed
    Write-Host ("    {0} after {1:hh\:mm\:ss}" -f $st.dispatchState, ((Get-Date) - $started))

    if ($st.dispatchState -eq 'FAILED' -or $st.isFailed) {
        throw "$Id FAILED in Splunk (SID $sid): $($st.messages | ConvertTo-Json -Compress)"
    }
    $splunkCount = [int]$st.resultCount

    # Anything that could mean incomplete results: finalized (stopped early), Splunk warnings/errors, or the result cap reached.
    $issues = @()
    if ($st.isFinalized -eq $true -or "$($st.isFinalized)" -eq '1') { $issues += 'job was finalized (stopped early)' }
    foreach ($m in @($st.messages)) {
        if ($m -and $m.type -in @('WARN', 'ERROR', 'FATAL')) { $issues += "$($m.type): $($m.text)" }
    }
    if ($splunkCount -ge $MaxCount) { $issues += "result count reached max_count ($MaxCount)" }

    # Page through all results
    $rows = New-Object System.Collections.Generic.List[object]
    $offset = 0
    while ($offset -lt $splunkCount) {
        $page = Invoke-Splunk -Method Get -Path "/services/search/jobs/$sid/results?output_mode=json&count=$PageSize&offset=$offset"
        $got = @($page.results).Count
        if ($got -eq 0) { break }
        foreach ($r in @($page.results)) { $rows.Add($r) }
        $offset += $got
    }

    $data = @(foreach ($r in $rows) {
        $o = [ordered]@{}
        foreach ($c in $Columns) {
            $v = $r.$c
            if ($v -is [array]) { $v = $v -join '; ' }
            $o[$c] = $v
        }
        [pscustomobject]$o
    })

    Write-Host ("    Splunk result count={0}  rows received={1}" -f $splunkCount, $data.Count)
    # Keep a copy on disk straight away, so nothing is lost if a later step fails
    Set-Content -LiteralPath (Join-Path $WorkDir "${Id}_search.txt") -Value $Spl -Encoding UTF8
    if ($data.Count) { $data | Export-Csv -LiteralPath (Join-Path $WorkDir "${Id}_results.csv") -NoTypeInformation -Encoding UTF8 }
    else { Set-Content -LiteralPath (Join-Path $WorkDir "${Id}_results.csv") -Value ('"' + ($Columns -join '","') + '"') -Encoding UTF8 }
    foreach ($i in $issues) { Write-Host "    SPLUNK ISSUE: $i" -ForegroundColor Red }
    if ($data.Count -ne $splunkCount) { $issues += "rows received ($($data.Count)) do not equal Splunk's result count ($splunkCount)" }
    if ($issues.Count) { throw "$Id results may be incomplete (SID $sid): $($issues -join ' | ')" }

    $shot = @{ File = ''; Confirmed = $true }
    if (-not $NoScreenshot) { $shot = Save-SplunkScreenshot $Id $sid }

    [pscustomobject]@{ Id = $Id; Sid = $sid; Count = $splunkCount; Rows = $data; Shot = $shot.File; ShotConfirmed = $shot.Confirmed; Error = '' }
}


# ------------------------------------------------------------------ workbook (Excel)
# [W] WORKBOOK FUNCTIONS: used at the end of the run to fill the workbook in Excel.
# Values are written as text, except whole-number count columns, so Excel cannot re-interpret them
# (dates, leading '=', '1e5' and so on).
$NumericCols = @('objects_touched', 'logons')
$Disp = @{
    database = 'Database'; action = 'Action'; objects_touched = 'Objects touched'; application = 'Application'
    client_host = 'Client host'; interactive_tool = 'Known interactive tool'
    host = 'Server'; logons = 'Logons'
}
$Disp[$LogonTypeField] = 'Logon type'
function Get-Disp([string]$c) { if ($Disp.ContainsKey($c)) { $Disp[$c] } else { $c } }

$ClrLavender = 15523812; $ClrSection = 15917529; $ClrHeader = 6567967; $ClrWhite = 16777215
$ClrNote = 4210752; $ClrBorder = 10921638; $ClrLabel = 15921906
$xlTop = -4160; $xlLeft = -4131; $xlCenter = -4108

function Set-Cell($Sheet, [int]$Row, [int]$Col, $Value) {
    $c = $Sheet.Cells.Item($Row, $Col)
    if ($Value -is [int] -or $Value -is [int64] -or $Value -is [double]) { $c.NumberFormat = '0'; $c.Value2 = [double]$Value }
    else { $c.NumberFormat = '@'; $c.Value2 = [string]$Value }
}

# One line of text. -Span > 1 merges the cells across and wraps, with the row height set to fit.
function Write-Text($Sheet, [int]$Row, [string]$Text, [int]$Col = 1, [int]$Span = 8, [switch]$Bold, [switch]$Note, [switch]$Section) {
    Set-Cell $Sheet $Row $Col $Text
    $rng = $Sheet.Range($Sheet.Cells.Item($Row, $Col), $Sheet.Cells.Item($Row, $Col + [Math]::Max($Span, 1) - 1))
    if ($Span -gt 1) {
        [void]$rng.Merge(); $rng.WrapText = $true; $rng.VerticalAlignment = $xlTop; $rng.HorizontalAlignment = $xlLeft
        $perLine = [Math]::Max(20, [int]([double]$rng.Width / 5.6))
        $lines = [Math]::Max(1, [Math]::Ceiling($Text.Length / $perLine))
        $Sheet.Rows.Item($Row).RowHeight = 13.5 * $lines
    }
    if ($Bold -or $Section) { $rng.Font.Bold = $true }
    if ($Note) { $rng.Font.Color = $ClrNote }
    if ($Section) { $rng.Interior.Color = $ClrSection }
    return ($Row + 1)
}

# Label / value rows: label in column A, value merged across B..LastCol.
# -Fill shades the value cell: it is for a person to fill in.
function Write-Pairs($Sheet, [int]$Row, [object[]]$Pairs, [int]$LastCol = 8, [switch]$Fill) {
    foreach ($p in $Pairs) {
        $l = $Sheet.Cells.Item($Row, 1)
        Set-Cell $Sheet $Row 1 $p[0]; $l.Font.Bold = $true; $l.Interior.Color = $ClrLabel; $l.VerticalAlignment = $xlTop
        $null = Write-Text $Sheet $Row ([string]$p[1]) -Col 2 -Span ($LastCol - 1)
        $Sheet.Range($Sheet.Cells.Item($Row, 1), $Sheet.Cells.Item($Row, $LastCol)).Borders.Color = $ClrBorder
        if ($Fill) { $Sheet.Range($Sheet.Cells.Item($Row, 2), $Sheet.Cells.Item($Row, $LastCol)).Interior.Color = $ClrLavender }
        $Row++
    }
    return $Row
}

# A label with a dropdown for a person to set (for example Status: Met / Not met). Returns the next free row.
function Write-Dropdown($Sheet, [int]$Row, [string]$Label, [string]$List) {
    $next = Write-Pairs $Sheet $Row @(, @($Label, '')) -Fill
    $v = $Sheet.Cells.Item($Row, 2).Validation
    try { [void]$v.Delete() } catch { }
    [void]$v.Add(3, 1, 1, $List)      # 3 = list, 1 = stop on invalid entry, 1 = between
    return $next
}

# A table from objects. Header names come from $Disp. Returns the next free row.
function Write-Table($Sheet, [int]$Row, [object[]]$Rows, [string[]]$Columns, [int]$Col = 1) {
    $data = @($Rows | Where-Object { $null -ne $_ })
    $n = $data.Count + 1; $m = $Columns.Count
    $isNum = @(for ($j = 0; $j -lt $m; $j++) {
        $c = $Columns[$j]
        ($c -in $NumericCols) -and (@($data | Where-Object { [string]$_.$c -notmatch '^-?\d{1,15}$' }).Count -eq 0)
    })
    $arr = New-Object 'object[,]' $n, $m
    for ($j = 0; $j -lt $m; $j++) { $arr[0, $j] = [string](Get-Disp $Columns[$j]) }
    for ($i = 0; $i -lt $data.Count; $i++) {
        for ($j = 0; $j -lt $m; $j++) {
            $v = [string]$data[$i].($Columns[$j])
            if ($isNum[$j]) { $arr[($i + 1), $j] = [double]$v } else { $arr[($i + 1), $j] = $v }
        }
    }
    for ($j = 0; $j -lt $m; $j++) {
        $Sheet.Range($Sheet.Cells.Item($Row, $Col + $j), $Sheet.Cells.Item($Row + $n - 1, $Col + $j)).NumberFormat = $(if ($isNum[$j]) { '0' } else { '@' })
    }
    $rng = $Sheet.Range($Sheet.Cells.Item($Row, $Col), $Sheet.Cells.Item($Row + $n - 1, $Col + $m - 1))
    $rng.Value2 = $arr
    $rng.Borders.LineStyle = 1; $rng.Borders.Color = $ClrBorder; $rng.VerticalAlignment = $xlTop
    $hdr = $Sheet.Range($Sheet.Cells.Item($Row, $Col), $Sheet.Cells.Item($Row, $Col + $m - 1))
    $hdr.Font.Bold = $true; $hdr.Font.Color = $ClrWhite; $hdr.Interior.Color = $ClrHeader; $hdr.WrapText = $true
    if ($data.Count -eq 0) {
        $null = Write-Text $Sheet ($Row + 1) 'None found in the review period.' -Col $Col -Span 1 -Note
        return ($Row + 2)
    }
    return ($Row + $n)
}

# A shaded area where a person pastes or references evidence. Returns the next free row.
function Write-AttachBox($Sheet, [int]$Row, [string]$Label, [int]$Height = 6) {
    $Row = Write-Text $Sheet $Row $Label -Bold
    $rng = $Sheet.Range($Sheet.Cells.Item($Row, 1), $Sheet.Cells.Item($Row + $Height - 1, 8))
    $rng.Interior.Color = $ClrLavender
    foreach ($b in 7, 8, 9, 10) { $rng.Borders.Item($b).LineStyle = 1; $rng.Borders.Item($b).Color = $ClrBorder }   # outline only
    Set-Cell $Sheet $Row 1 'Paste or reference the evidence here.'
    $Sheet.Cells.Item($Row, 1).Font.Color = $ClrNote
    return ($Row + $Height + 1)
}

# Inserts a picture; returns the last row it covers.
function Add-Picture($Sheet, [string]$Path, [int]$Row, [int]$Col, [double]$Width) {
    if (-not $Path -or -not (Test-Path -LiteralPath $Path)) { return $Row }
    $anchor = $Sheet.Cells.Item($Row, $Col)
    $pic = $Sheet.Shapes.AddPicture($Path, 0, -1, $anchor.Left, $anchor.Top, -1, -1)
    $pic.LockAspectRatio = -1
    $pic.Width = $Width
    return [int]$pic.BottomRightCell.Row
}

# Runs $Body with an Excel instance and always closes Excel afterwards.
function Invoke-Excel([scriptblock]$Body) {
    $xl = New-Object -ComObject Excel.Application
    $xl.Visible = $false; $xl.DisplayAlerts = $false; $xl.ScreenUpdating = $false
    try { & $Body $xl }
    finally {
        try { foreach ($w in @($xl.Workbooks)) { $w.Close($false) } } catch { }
        $w = $null
        try { $xl.Quit() } catch { }
        try { [void][Runtime.InteropServices.Marshal]::ReleaseComObject($xl) } catch { }
        $xl = $null
        [GC]::Collect(); [GC]::WaitForPendingFinalizers(); [GC]::Collect(); [GC]::WaitForPendingFinalizers()
    }
}

function Get-SheetName([string]$Account, [hashtable]$Used) {
    $base = $(if ($Account -match '\\([^\\]+)$') { $Matches[1] } else { $Account }) -replace "[\\/\?\*\[\]:']", '_'
    if ($base.Length -gt 28) { $base = $base.Substring(0, 28) }
    $nm = $base; $n = 2
    while ($Used.ContainsKey($nm.ToLower())) { $nm = "$base~$n"; $n++ }
    $Used[$nm.ToLower()] = $true
    return $nm
}

# One search on an account tab: screenshot, "Rows returned", then the results as returned.
function Write-Evidence($Pg, [int]$Row, $Ev, [string[]]$Columns) {
    if (-not $Ev -or $Ev.Error) {
        return (Write-Text $Pg $Row ("This search did not complete, so there is no evidence here. Run the script again. Detail: {0}" -f $(if ($Ev) { $Ev.Error } else { 'not run' })) -Bold)
    }
    $r = $Row
    if ($Ev.Shot -and (Test-Path -LiteralPath $Ev.Shot)) {
        if (-not $Ev.ShotConfirmed) { $r = Write-Text $Pg $r 'CHECK THIS SCREENSHOT: the script could not confirm the Splunk search page was in front when it was taken. If it does not show the search, run the script again.' -Bold }
        $r = (Add-Picture $Pg $Ev.Shot $r 1 $PicWidth) + 2
    }
    else { $r = Write-Text $Pg $r 'No screenshot was taken in this run.' -Note }
    $r = Write-Text $Pg $r ("Rows returned: {0}" -f $Ev.Count) -Bold
    return (Write-Table $Pg $r $Ev.Rows $Columns)
}

$ToolList = ($HumanTools -replace '^\(\?i\)', '') -replace '\|', ', '
$S1Cols = @('database', 'action', 'objects_touched', 'application', 'client_host', 'interactive_tool')
$S2Cols = @('host', $LogonTypeField, 'logons')

# Writes one account tab. Returns the rows of the cells the Leadsheet links to.
function Write-AccountPage($Pg, $Acct, $Res) {
    $isDomain = ($Acct.Type -ne 'SQL login')     # a Windows account (domain or local): Search 2 applies
    $s1 = $Res.S1; $s2 = $Res.S2
    $s1ok = ($s1 -and -not $s1.Error); $s2ok = ($s2 -and -not $s2.Error)
    $rows1 = @(if ($s1ok) { $s1.Rows }); $rows2 = @(if ($s2ok) { $s2.Rows })

    # What the searches show, in one line each. The script states what was observed; it does not set a status.
    $tools = @($rows1 | Where-Object { $_.interactive_tool -eq 'Yes' } | ForEach-Object { $_.application } | Select-Object -Unique)
    $notRec = @($rows1 | Where-Object { $_.application -eq '(not recorded)' -or $_.client_host -eq '(not recorded)' }).Count
    $s1empty = ($s1ok -and $rows1.Count -eq 0); $s2empty = ($isDomain -and $s2ok -and $rows2.Count -eq 0)
    $emptyText = 'Search 1 returned no rows although the account is in the population, so nothing is confirmed: check the account name on the Population tab matches the population search result exactly, then run again.'
    $toolText = if (-not $s1ok) { 'Search 1 did not complete.' } elseif ($s1empty) { $emptyText }
                else { $(if ($tools.Count) { "Yes: $($tools -join '; ')." } else { 'None.' }) + $(if ($notRec) { " Application or client host not recorded on $notRec row(s): review." } else { '' }) }
    $logonText = if (-not $isDomain) { 'Not applicable: SQL login.' }
                 elseif (-not $s2ok) { 'Search 2 did not complete.' }
                 elseif ($s2empty) { 'Search 2 returned no logon events for this account, so an absence of interactive logons is not confirmed: review.' }
                 else {
                     $inter = [int64](($rows2 | Where-Object { ([string]$_.$LogonTypeField).Trim() -in $InteractiveTypes } | Measure-Object -Property logons -Sum).Sum)
                     $unk   = [int64](($rows2 | Where-Object { ([string]$_.$LogonTypeField).Trim() -notmatch '^\d+$' } | Measure-Object -Property logons -Sum).Sum)
                     "$inter." + $(if ($unk) { " Logon type not recorded on $unk logon(s): review." } else { '' })
                 }
    $schema = @($rows1 | Where-Object { $_.action -in @('Create', 'Alter', 'Drop') } | ForEach-Object { $_.action } | Select-Object -Unique)
    $schemaText = if (-not $s1ok) { 'Search 1 did not complete.' } elseif ($s1empty) { $emptyText } elseif ($schema.Count) { "Yes: $($schema -join ', ') (see Search 1)." } else { 'None.' }

    $out = @{}
    $null = Write-Text $Pg 1 "Service account assessment: $($Acct.Account)" -Bold
    $Pg.Cells.Item(1, 1).Font.Size = 14
    $r = Write-Pairs $Pg 3 @(@('Account', $Acct.Account), @('Account type', $Acct.Type), @('Server set', $Acct.ServerSet))
    $out.Owner = $r
    $r = Write-Pairs $Pg $r @(@('Owner', ''), @('Documented purpose', '')) -Fill

    $r = Write-Text $Pg ($r + 1) 'Search 1: SQL audit activity' -Section
    $r = Write-Text $Pg $r "Changes made by this account in the in-scope databases, $PeriodText. Same filters as the Population search (see the Population tab)." -Note
    $r = Write-Text $Pg $r "Known interactive tool is Yes when the application name contains one of: $ToolList. Application and client host are reported by the connecting client." -Note
    $r = Write-Evidence $Pg $r $s1 $S1Cols

    $r = Write-Text $Pg ($r + 1) 'Search 2: Windows logons (EventCode 4624)' -Section
    if ($isDomain) {
        $r = Write-Text $Pg $r "Logons by this account name on the in-scope SQL servers, $PeriodText, by server and logon type." -Note
        $r = Write-Text $Pg $r 'Logon types as named by Microsoft: 0 System, 2 Interactive, 3 Network, 4 Batch, 5 Service, 7 Unlock, 8 NetworkCleartext, 9 NewCredentials, 10 RemoteInteractive, 11 CachedInteractive, 12 CachedRemoteInteractive, 13 CachedUnlock. Counted as interactive here: 2, 7, 10, 11, 12, 13.' -Note
        $r = Write-Text $Pg $r 'Source: Microsoft, event 4624, Logon types and descriptions: https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4624' -Note
        $r = Write-Evidence $Pg $r $s2 $S2Cols
    } else {
        $r = Write-Text $Pg $r 'Not applicable: SQL login. A SQL login cannot sign in to Windows, so no search was run.' -Note
    }

    $r = Write-Text $Pg ($r + 1) '1. Non-interactive use' -Section
    $r = Write-Text $Pg $r 'The credential can only be retrieved through an approved checkout and is rotated after each retrieval. No indicators of interactive use were observed in the period.' -Note
    $r = Write-Pairs $Pg $r @(, @('Credential retrievals', 'See criterion 3 (retrievals in the period, the reason for each, and the rotation that followed).'))
    $r = Write-Text $Pg $r 'Supporting indicators from Splunk. Search 1 covers change activity only; an empty or clean result is the absence of an indicator, not proof.' -Note
    $r = Write-Pairs $Pg $r @(@('Known interactive tools seen', "$toolText See Search 1."), @('Interactive Windows logons', "$logonText$(if ($isDomain) { ' See Search 2.' })"))
    $r = Write-Dropdown $Pg $r 'Sources as expected (owner)' 'Yes,No'
    $out.S1 = $r; $r = Write-Dropdown $Pg $r 'Status' 'Met,Not met'

    $r = Write-Text $Pg ($r + 1) '2. Defined activity' -Section
    $r = Write-Text $Pg $r 'Activity is consistent with the documented purpose.' -Note
    $r = Write-Pairs $Pg $r @(@('Activity', 'See Search 1.'), @('Schema changes (create, alter, drop)', $schemaText))
    $out.S2 = $r; $r = Write-Dropdown $Pg $r 'Status' 'Met,Not met'

    $r = Write-Text $Pg ($r + 1) '3. Credential custody' -Section
    $r = Write-Text $Pg $r 'The credential is vaulted; checkout requires approval; each retrieval in the period has a reason and was followed by a password rotation.' -Note
    $r = Write-Pairs $Pg $r @(, @('Result', '')) -Fill
    $r = Write-AttachBox $Pg $r 'CyberArk evidence: the checkout report for this account and period and, for each retrieval, the reason or ticket and the password change that followed'
    $out.S3 = $r - 1; $r = Write-Dropdown $Pg ($r - 1) 'Status' 'Met,Not met'

    $r = Write-Text $Pg ($r + 1) '4. Least privilege' -Section
    $r = Write-Text $Pg $r 'The account''s entitlements were reviewed in the user access review (UAR).' -Note
    $r = Write-Pairs $Pg $r @(, @('Result', '')) -Fill
    $r = Write-AttachBox $Pg $r 'User access review evidence (UAR name and date, and the entitlements as reviewed)'
    $out.S4 = $r - 1; $r = Write-Dropdown $Pg ($r - 1) 'Status' 'Met,Not met'

    $r = Write-Text $Pg ($r + 1) '5. Accountability' -Section
    $r = Write-Text $Pg $r 'An owner is identified, and the owner has confirmed the documented purpose.' -Note
    $r = Write-Pairs $Pg $r @(, @('Result (change ticket and date)', '')) -Fill
    $out.S5 = $r; $r = Write-Dropdown $Pg $r 'Status' 'Met,Not met'

    $r = Write-Text $Pg ($r + 1) 'Conclusion' -Section
    $out.Decision = $r; $r = Write-Dropdown $Pg $r 'Owner decision' 'Exclude,Include'
    $null = Write-Pairs $Pg $r @(, @('Notes', '')) -Fill
    return $out
}

function Build-Workbook {
    Invoke-Excel {
        param($xl)
        $wbk = $xl.Workbooks.Open($WorkbookCopy, 0, $true)
        $ls = $wbk.Worksheets.Item('Leadsheet')
        $pop = $wbk.Worksheets.Item('Population')
        Set-Cell $ls 3 2 $PeriodText
        Set-Cell $ls 4 2 ($Hosts -join ', ')
        Set-Cell $pop 3 2 $PeriodText
        if ($runFailed -or $NoScreenshot) {
            Set-Cell $ls 2 1 $(if ($runFailed) { 'RUN FAILED: one or more searches did not complete or returned no rows. Do not use this workbook as evidence.' } else { 'TEST RUN: no screenshots were taken. Do not use this workbook as evidence.' })
            $ls.Cells.Item(2, 1).Font.Bold = $true; $ls.Cells.Item(2, 1).Font.Color = 255
        }

        # One tab per Non-human account: a copy of the hidden 'Account Template' tab, in Population order
        $tpl = $wbk.Worksheets.Item('Account Template')
        $tpl.Visible = -1
        $after = $pop
        $used = @{ 'leadsheet' = 1; 'population' = 1; 'account template' = 1 }
        $lr = $LeadFirstRow
        for ($i = 0; $i -lt $Accounts.Count; $i++) {
            $a = $Accounts[$i]
            $popRow = $PopHeaderRow + 1 + $i
            if ($a.Class -ne 'Non-human') { Set-Cell $pop $popRow $PopTabCol 'None'; continue }
            $nm = Get-SheetName $a.Account $used
            [void]$tpl.Copy([System.Reflection.Missing]::Value, $after)
            $pg = $wbk.Worksheets.Item($after.Index + 1)
            $pg.Name = $nm
            $c = Write-AccountPage $pg $a $script:Results[$a.Key]
            $after = $pg
            Write-Host "    account tab: $nm"

            $q = "'" + $nm + "'!"
            $pop.Cells.Item($popRow, $PopTabCol).Formula = "=HYPERLINK(`"#$($q)A1`",`"$nm`")"
            Set-Cell $ls $lr 1 $a.Account
            Set-Cell $ls $lr 2 $a.ServerSet
            $ls.Cells.Item($lr, 3).Formula = "=IF($($q)B$($c.Owner)=`"`",`"`",$($q)B$($c.Owner))"
            $k = 4
            foreach ($cellRow in $c.S1, $c.S2, $c.S3, $c.S4, $c.S5, $c.Decision) {
                $ls.Cells.Item($lr, $k).Formula = "=IF($($q)B$cellRow=`"`",`"`",$($q)B$cellRow)"
                $k++
            }
            $ls.Cells.Item($lr, 10).Formula = "=HYPERLINK(`"#$($q)A1`",`"Open`")"
            $lr++
        }
        [void]$tpl.Delete()
        if ($lr -gt $LeadFirstRow) {
            $rng = $ls.Range($ls.Cells.Item($LeadFirstRow, 1), $ls.Cells.Item($lr - 1, 10))
            $rng.Borders.LineStyle = 1; $rng.Borders.Color = $ClrBorder; $rng.VerticalAlignment = $xlTop
            $ls.Range($ls.Cells.Item($LeadFirstRow, 4), $ls.Cells.Item($lr - 1, 10)).HorizontalAlignment = $xlCenter
        }

        [void]$ls.Activate()
        [void]$wbk.SaveAs($WorkbookOut, 51)
        [void]$wbk.Close($false)
        Write-Host "Workbook saved: $WorkbookOut"
    }
}


# ------------------------------------------------------------------ read an .xlsx table (no Excel needed)
# Reads one sheet of an .xlsx file (it is a zip of XML files) and returns the rows below a header row
# as objects keyed by the header names. Stops at the first row with an empty first column, and fails if
# column A has values below a blank row.
function Read-XlsxTable([string]$Path, [string]$SheetName, [int]$HeaderRow) {
    Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path $Path).Path)
    try {
        function Get-ZipXml($name) {
            $e = $zip.Entries | Where-Object { $_.FullName -eq $name } | Select-Object -First 1
            if (-not $e) { return $null }
            $sr = New-Object IO.StreamReader($e.Open()); try { [xml]$sr.ReadToEnd() } finally { $sr.Dispose() }
        }
        $wbx  = Get-ZipXml 'xl/workbook.xml'
        $rels = Get-ZipXml 'xl/_rels/workbook.xml.rels'
        $sheet = @($wbx.workbook.sheets.sheet) | Where-Object { $_.name -eq $SheetName } | Select-Object -First 1
        if (-not $sheet) { throw "Sheet '$SheetName' not found in $Path" }
        $rid = $sheet.GetAttribute('id', 'http://schemas.openxmlformats.org/officeDocument/2006/relationships')
        $target = (@($rels.Relationships.Relationship) | Where-Object { $_.Id -eq $rid }).Target
        $target = if ($target.StartsWith('/')) { $target.TrimStart('/') } else { 'xl/' + $target }
        $shared = @()
        $ssx = Get-ZipXml 'xl/sharedStrings.xml'
        if ($ssx) { $shared = @($ssx.sst.si | ForEach-Object { if ($_.t -ne $null) { if ($_.t -is [string]) { $_.t } else { $_.t.'#text' } } else { (@($_.r) | ForEach-Object { if ($_.t -is [string]) { $_.t } else { $_.t.'#text' } }) -join '' } }) }
        $sx = Get-ZipXml $target
        $grid = @{}
        foreach ($row in @($sx.worksheet.sheetData.row)) {
            $rn = [int]$row.r
            foreach ($c in @($row.c)) {
                if (-not $c) { continue }
                $col = 0; foreach ($ch in ($c.r -replace '\d', '').ToCharArray()) { $col = $col * 26 + ([int][char]$ch - 64) }
                $v = $null
                switch ($c.t) {
                    's'         { $v = $shared[[int]$c.v] }
                    'inlineStr' { $v = if ($c.is.t -is [string]) { $c.is.t } else { $c.is.t.'#text' } }
                    default     { $v = if ($c.v -is [string]) { $c.v } elseif ($c.v) { $c.v.'#text' } else { $null } }
                }
                if ($v -ne $null) { $grid["$rn,$col"] = [string]$v }
            }
        }
        $headers = @{}
        for ($col = 1; $col -le 200; $col++) { $h = $grid["$HeaderRow,$col"]; if ($h) { $headers[$col] = $h.Trim() } }
        $nonEmptyA = @($grid.Keys | Where-Object { ($_ -split ',')[1] -eq '1' -and [int](($_ -split ',')[0]) -gt $HeaderRow -and $grid[$_].Trim() }).Count
        $out = New-Object System.Collections.Generic.List[object]
        for ($rn = $HeaderRow + 1; $rn -le $HeaderRow + 100000; $rn++) {
            if (-not $grid["$rn,1"]) { break }
            $o = [ordered]@{}
            foreach ($col in ($headers.Keys | Sort-Object)) { $o[$headers[$col]] = $(if ($grid.ContainsKey("$rn,$col")) { $grid["$rn,$col"].Trim() } else { '' }) }
            $out.Add([pscustomobject]$o)
        }
        if ($nonEmptyA -ne $out.Count) { throw "Tab '$SheetName' has a blank row inside the table (read $($out.Count) rows, column A has $nonEmptyA values). Remove blank rows and run again." }
        return $out.ToArray()
    } finally { $zip.Dispose() }
}

# Tab names of an .xlsx file, in order (no Excel needed)
function Get-XlsxSheetNames([string]$Path) {
    Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path $Path).Path)
    try {
        $e = $zip.Entries | Where-Object { $_.FullName -eq 'xl/workbook.xml' } | Select-Object -First 1
        $sr = New-Object IO.StreamReader($e.Open()); try { [xml]$x = $sr.ReadToEnd() } finally { $sr.Dispose() }
        return @(@($x.workbook.sheets.sheet) | ForEach-Object { $_.name })
    } finally { $zip.Dispose() }
}

# ================================== MAIN FLOW: steps A to F ==================================
# [A] READ THE SCOPE: server_sets.csv and the review period.
$ServerSetsPath = (Resolve-Path $ServerSetsCsv).Path
$ServerSets = @(Import-Csv -LiteralPath $ServerSetsPath)
# Trim stray spaces in every value (a trailing space would silently match nothing in Splunk)
foreach ($row in @($ServerSets)) {
    foreach ($pr in $row.PSObject.Properties) { if ($pr.Value -is [string]) { $pr.Value = $pr.Value.Trim() } }
}
if ($ServerSets.Count -eq 0) { throw 'server_sets.csv has no rows.' }
foreach ($col in 'server_set','host','in_scope_databases') {
    if ($col -notin $ServerSets[0].PSObject.Properties.Name) { throw "server sets CSV is missing column '$col'" }
}
$dupHosts = @($ServerSets | Group-Object { $_.host.ToLower() } | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Name })
if ($dupHosts.Count) { throw "server sets CSV lists these hosts more than once: $($dupHosts -join ', '). Each host must be in exactly one row." }

# Period: StartDate 00:00 local to (EndDate + 1 day) 00:00 local, sent to Splunk as epoch seconds
$PeriodText    = '{0} to {1}' -f $StartDate.ToString('yyyy-MM-dd'), $EndDate.ToString('yyyy-MM-dd')
$PeriodStart   = $StartDate.Date
$PeriodEnd     = $EndDate.Date.AddDays(1)
$EarliestEpoch = [int64]([DateTimeOffset]$PeriodStart).ToUnixTimeSeconds()
$LatestEpoch   = [int64]([DateTimeOffset]$PeriodEnd).ToUnixTimeSeconds()

$Hosts       = @($ServerSets.host | Select-Object -Unique)
$HostDbPairs = foreach ($s in $ServerSets) {
    foreach ($db in ($s.in_scope_databases -split ';')) { if ($db.Trim()) { ("{0}|{1}" -f $s.host, $db.Trim()).ToLower() } }
}
$HostsSpl   = ConvertTo-SplList $Hosts
$HostDbSpl  = ConvertTo-SplList $HostDbPairs
# host -> server_set, as an SPL case() expression
$SetCaseSpl = 'case(' + ((($ServerSets | Group-Object server_set) | ForEach-Object {
    'in(lower(host), {0}), {1}' -f (ConvertTo-SplList @($_.Group | ForEach-Object { $_.host.ToLower() })), (ConvertTo-SplString $_.Name) }) -join ', ') + ', true(), "")'

# =====================================================================================
# QUERIES
# All logic that selects and summarizes data is in the Splunk search text below (no Splunk macros or
# lookups). The population search and Search 1 share the same filter, so an account's tab shows the
# same activity that put it in the population:
#   1. Read the SQL Server audit events (Windows Security log, EventCode 33205) from the in-scope
#      SQL servers for the review period.
#   2. From each event, read the action, whether it was permitted, the object type, the account and
#      the database.
#   3. Keep the event if the database is one of the in-scope databases on that server.
#   4. Keep permitted (succeeded = true) inserts, updates and deletes (IN, UP, DL) on user tables
#      (class_type = U), and permitted creates, alters and drops (CR, AL, DR) of any object type.
#   5. Drop events that carry a stored-procedure call stack ("<frame "): those changes were made
#      through the application's stored procedures, as in the Database Change Review query.
# =====================================================================================
$SqlFilter = @'
| fields _time host Message
| rex field=Message "(?<![a-z_])action_id:(?<action_id>\S*)"
| rex field=Message "(?<![a-z_])succeeded:(?<succeeded>\S*)"
| rex field=Message "(?<![a-z_])class_type:(?<class_type>\S*)"
| rex field=Message "(?<![a-z_])server_principal_name:(?<server_principal_name>.*?)(?=\s+[a-z_]+:|$)"
| rex field=Message "(?<![a-z_])database_name:(?<database_name>.*?)(?=\s+[a-z_]+:|$)"
| where isnotnull(server_principal_name) AND server_principal_name!=""
| where in(lower(host."|".database_name), __HOSTDB__)
| where lower(trim(succeeded))="true" AND ((in(action_id, "IN", "UP", "DL") AND upper(trim(class_type))="U") OR in(action_id, "CR", "AL", "DR"))
| where NOT like(Message, "%<frame %")
'@
$SqlFilter = $SqlFilter.Replace('__HOSTDB__', $HostDbSpl)
$SqlSource = 'index=__IDX__ source="WinEventLog:Security" EventCode=33205 host IN (__HOSTS__)'.Replace('__IDX__', $WinEventIndex).Replace('__HOSTS__', $HostsSpl)

# ---- Population search (run by hand in Splunk Web): one row per account in the change review population.
$PopulationSpl = ($SqlSource + " earliest=$EarliestEpoch latest=$LatestEpoch`n" + $SqlFilter + "`n" + @'
| eval account=lower(server_principal_name), server_set=__SETCASE__
| stats values(server_set) AS server_set BY account
| eval server_set=mvjoin(server_set, "; ")
| sort 0 account
| table account server_set
'@).Replace('__SETCASE__', $SetCaseSpl)

# ---- Search 1 (per account): the account's changes, as database x action x application x client host.
#   The account name is also given as a search term so Splunk reads only events that mention it; the
#   exact match on the account is the where clause after the fields are read.
#   objects_touched is the number of distinct objects. interactive_tool is Yes when the application
#   name contains a known interactive tool (see $HumanTools at the top). It is an indicator only: the
#   application name is reported by the connecting client.
function Get-Search1Spl([string]$Account) {
    $bare = if ($Account -match '\\([^\\]+)$') { $Matches[1] } else { $Account }
    ('search ' + $SqlSource + ' ' + (ConvertTo-SplString $bare) + "`n" + $SqlFilter + "`n" + @'
| where lower(server_principal_name)=__ACCT__
| rex field=Message "(?<![a-z_])object_name:(?<object_name>.*?)(?=\s+[a-z_]+:|$)"
| rex field=Message "(?<![a-z_])application_name:(?<application_name>.*?)(?=\s+[a-z_]+:|$)"
| rex field=Message "(?<![a-z_])host_name:(?<host_name>.*?)(?=\s+[a-z_]+:|$)"
| eval action=case(action_id="IN","Insert", action_id="UP","Update", action_id="DL","Delete", action_id="CR","Create", action_id="AL","Alter", action_id="DR","Drop")
| eval application=if(isnull(application_name) OR trim(application_name)="", "(not recorded)", trim(application_name))
| eval client_host=if(isnull(host_name) OR trim(host_name)="", "(not recorded)", trim(host_name))
| stats dc(object_name) AS objects_touched BY database_name action application client_host
| eval interactive_tool=if(match(application, "__TOOLS__"), "Yes", "No")
| rename database_name AS database
| sort 0 database action application client_host
| table database action objects_touched application client_host interactive_tool
'@).Replace('__ACCT__', (ConvertTo-SplString $Account.ToLower())).Replace('__TOOLS__', $HumanTools)
}

# ---- Search 2 (per domain or local account): Windows logons (EventCode 4624) on the in-scope SQL
#   servers, counted by server and logon type. The account is matched as a quoted search term: the
#   user name without the domain, anywhere in the event. On a logon event the name appears under
#   New Logon (the Subject is empty), so this selects logons by that account.
#   The script adds up the logons whose type is interactive: 2 (console), 7 (unlock), 10 (Remote
#   Desktop), 11 (cached), 12 (cached Remote Desktop), 13 (cached unlock). The tab shows the same legend.
function Get-Search2Spl([string]$Account) {
    $bare = $(if ($Account -match '\\([^\\]+)$') { $Matches[1] } else { $Account }).ToLower()
    @'
search index=__IDX__ EventCode=4624 host IN (__HOSTS__) __NAME__
| stats count AS logons BY host __TYPEFIELD__
'@.Replace('__IDX__', $WinEventIndex).Replace('__HOSTS__', $HostsSpl).Replace('__TYPEFIELD__', $LogonTypeField).Replace('__NAME__', (ConvertTo-SplString $bare))
}

# [P] -PopulationSearch: print the population search and stop. Nothing is sent to Splunk.
if ($PopulationSearch) {
    Write-Banner "POPULATION SEARCH for $PeriodText - paste into Splunk Web and run it"
    Write-Host $PopulationSpl
    Write-Host ''
    try { Set-Clipboard -Value $PopulationSpl; Write-Host 'Copied to the clipboard.' -ForegroundColor Green } catch { Write-Host 'Could not copy to the clipboard; select the text above.' -ForegroundColor Yellow }
    Write-Host 'The review period is inside the search (earliest / latest), so the time picker setting does not matter.'
    Write-Host 'Next: screenshot the finished search (search, time range, result count, clock) and paste it into the Population tab;'
    Write-Host 'copy the account and server_set columns into the Accounts returned table; set Account type and Human or non-human'
    Write-Host 'for every account; save and close the workbook; put its path in $Workbook at the top of this script; run the script.'
    return
}

# [B] SET UP THE RUN FOLDER, then read the Population tab of your workbook (or, with -RebuildFrom,
#     load the saved results of an earlier run). The run stops here if anything is missing.
# Working files go to _working inside the run folder and are kept: the input workbook copy, the text
# and results of every search, the screenshots, the transcript and RunState.xml.
$script:Results = @{}
$script:RunError = ''
$Accounts = @(); $Todo = @()
if ($RebuildFrom) {
    $RunDir  = (Resolve-Path $RebuildFrom).Path
    $WorkDir = Join-Path $RunDir '_working'
    $statePath = Join-Path $WorkDir 'RunState.xml'
    if (-not (Test-Path -LiteralPath $statePath)) { throw "No saved results in $WorkDir (RunState.xml not found). That run cannot be rebuilt." }
    Start-Transcript -Path (Join-Path $WorkDir 'Transcript_Rebuild.txt') | Out-Null
    $state = Import-Clixml -LiteralPath $statePath
    $RunId = [string]$state.RunId; $PeriodText = [string]$state.PeriodText; $Hosts = @($state.Hosts)
    if ($state.NoScreenshot) { $NoScreenshot = $true }
    $Accounts = @($state.Accounts); $script:Results = $state.Results
    # Screenshots are looked up in this folder's _working, in case the run folder was moved
    foreach ($k in @($script:Results.Keys)) {
        foreach ($sx in 'S1', 'S2') { $ev = $script:Results[$k][$sx]; if ($ev -and $ev.Shot) { $ev.Shot = Join-Path $WorkDir (Split-Path -Leaf $ev.Shot) } }
    }
    $Todo = @($Accounts | Where-Object { $_.Class -eq 'Non-human' })
    Write-Banner "REBUILDING THE WORKBOOK from the saved results in $RunDir (nothing is sent to Splunk)"
} else {
    if (-not $Workbook) { throw 'No workbook given. Put the path of your filled-in workbook in $Workbook in the SETTINGS at the top of this script.' }
    $WorkbookPath = (Resolve-Path $Workbook).Path
    $RunStart = Get-Date
    $RunId    = $RunStart.ToString('yyyyMMdd_HHmmss')
    $RunDir   = Join-Path (Resolve-Path $OutputRoot) "SvcAcctEvidence_$RunId"
    $WorkDir  = Join-Path $RunDir '_working'
    New-Item -ItemType Directory -Path $WorkDir -Force | Out-Null
    Start-Transcript -Path (Join-Path $WorkDir 'Transcript.txt') | Out-Null
}
$WorkbookCopy = Join-Path $WorkDir 'Workbook_Input.xlsx'
$WorkbookOut  = Join-Path $RunDir "SvcAcct_Exclusion_Assessment_$RunId.xlsx"

try {
if (-not $RebuildFrom) {
try { Copy-Item -LiteralPath $WorkbookPath -Destination $WorkbookCopy -ErrorAction Stop }
catch { throw "Could not copy $WorkbookPath ($($_.Exception.Message)). Close it in Excel and run again." }
$sheetNames = @(Get-XlsxSheetNames $WorkbookCopy)
foreach ($s in 'Leadsheet', 'Population') { if ($s -notin $sheetNames) { throw "$WorkbookPath has no '$s' tab. Use a copy of the template." } }
if ('Account Template' -notin $sheetNames) { throw "$WorkbookPath has already been through the script (no 'Account Template' tab). Use the workbook you filled in, not a finished one." }
$popRows = @(Read-XlsxTable $WorkbookCopy 'Population' $PopHeaderRow)
if ($popRows.Count -eq 0) { throw "No accounts found on the Population tab (the table starts on row $($PopHeaderRow + 1))." }
foreach ($col in 'Account', 'Server set', 'Account type', 'Human or non-human') {
    if ($col -notin $popRows[0].PSObject.Properties.Name) { throw "Column '$col' not found in row $PopHeaderRow of the Population tab. Do not rename or move the columns." }
}
$Accounts = @($popRows | ForEach-Object {
    [pscustomobject]@{ Account = $_.Account; Key = $_.Account.ToLower(); ServerSet = $_.'Server set'; Type = $_.'Account type'; Class = $_.'Human or non-human' }
})
$bad = @($Accounts | Where-Object { $_.Class -notin $Classes })
if ($bad.Count) { throw ("{0} account(s) are not marked Human or Non-human, e.g. {1}. Classify every account, save, and run again." -f $bad.Count, (($bad | Select-Object -First 3 | ForEach-Object { $_.Account }) -join ', ')) }
$bad = @($Accounts | Where-Object { $_.Class -eq 'Non-human' -and $_.Type -notin $AccountTypes })
if ($bad.Count) { throw ("{0} Non-human account(s) have no Account type ({1}), e.g. {2}. Set it, save, and run again." -f $bad.Count, ($AccountTypes -join ' / '), (($bad | Select-Object -First 3 | ForEach-Object { $_.Account }) -join ', ')) }
$dups = @($Accounts | Group-Object Key | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Name })
if ($dups.Count) { throw "These accounts are listed more than once on the Population tab: $($dups -join ', ')." }
$Todo = @($Accounts | Where-Object { $_.Class -eq 'Non-human' })
if ($Todo.Count -eq 0) { throw 'No accounts are marked Non-human; nothing to assess.' }

# [C] SHOW THE SETTINGS
Write-Banner 'SERVICE ACCOUNT EXCLUSION EVIDENCE COLLECTION'
$nDomain = @($Todo | Where-Object { $_.Type -ne 'SQL login' }).Count
$banner = [ordered]@{
    'Run started'          = $RunStart.ToString('yyyy-MM-dd HH:mm:ss zzz')
    'Workbook'             = $WorkbookPath
    'Accounts'             = "$($Accounts.Count) on the Population tab; $($Todo.Count) Non-human to assess ($nDomain Windows accounts, $($Todo.Count - $nDomain) SQL logins)"
    'Searches to run'      = "$($Todo.Count + $nDomain) (one at a time)"
    'Review period'        = "$PeriodText (earliest=$EarliestEpoch latest=$LatestEpoch)"
    'In-scope SQL servers' = ($Hosts -join ', ')
    'Splunk API'           = $SplunkBaseUrl
    'Splunk Web'           = $SplunkWebUrl
    'Windows event index'  = $WinEventIndex
    'Output folder'        = $RunDir
}
$banner.GetEnumerator() | ForEach-Object { Write-Host ("{0,-22}: {1}" -f $_.Key, $_.Value) }
if (-not $NoScreenshot) { Write-Host 'Do not touch the keyboard or mouse until the run prints RUN FINISHED.' -ForegroundColor Green }

# [D] CONNECT TO SPLUNK AND RUN THE SEARCHES, one account at a time. A search that fails is recorded
#     against its account and the run carries on with the next one.
$KeepAwakeOk = Enable-KeepAwake
if (-not $KeepAwakeOk) { Write-Host 'Could not keep the screen awake: set your screen lock timeout longer than the run.' -ForegroundColor Yellow }
Connect-Splunk
$null = Invoke-Splunk -Method Get -Path '/services/authentication/current-context?output_mode=json'   # fails here if the token or address is wrong

$n = 0
foreach ($a in $Todo) {
    $n++
    $tag = 'A{0:D2}' -f $n
    Write-Host ''
    Write-Host ("Account {0} of {1}: {2} ({3})" -f $n, $Todo.Count, $a.Account, $a.Type) -ForegroundColor Cyan
    $res = @{ S1 = $null; S2 = $null }
    try { $res.S1 = Invoke-Evidence -Id "${tag}_Search1" -Spl (Get-Search1Spl $a.Account) -Columns $S1Cols }
    catch { Write-Host "    SEARCH 1 FAILED: $($_.Exception.Message)" -ForegroundColor Red; $res.S1 = [pscustomobject]@{ Error = $_.Exception.Message; ShotConfirmed = $true; Count = '' } }
    if ($a.Type -ne 'SQL login') {
        try { $res.S2 = Invoke-Evidence -Id "${tag}_Search2" -Spl (Get-Search2Spl $a.Account) -Columns $S2Cols }
        catch { Write-Host "    SEARCH 2 FAILED: $($_.Exception.Message)" -ForegroundColor Red; $res.S2 = [pscustomobject]@{ Error = $_.Exception.Message; ShotConfirmed = $true; Count = '' } }
    }
    $script:Results[$a.Key] = $res
    Save-State
}
}   # end of: not a rebuild

} catch {
    # [X] AN ERROR OUTSIDE A SEARCH (inputs, Splunk sign-in): the run stops and step F reports it.
    $script:RunError = $_.Exception.Message
    Write-Host "RUN STOPPED: $($script:RunError)" -ForegroundColor Red
} finally {
# ------------------------------------------------------------------------------ run summary
# [F] ALWAYS RUNS AT THE END: summary, workbook, then _working is deleted if the run is clean.
$summary = @(foreach ($a in $Todo) {
    $res = $script:Results[$a.Key]
    if (-not $res) { continue }
    $parts = @($res.S1, $res.S2) | Where-Object { $_ }
    [pscustomobject]@{
        Account = $a.Account
        'Search 1 rows' = $res.S1.Count
        'Search 2 rows' = $(if ($res.S2) { $res.S2.Count } else { 'n/a' })
        Status = $(if ($parts | Where-Object { $_.Error }) { 'FAILED' }
                   elseif ($res.S1.Count -eq 0) { 'FAILED: SEARCH 1 RETURNED NO ROWS' }
                   elseif ($NoScreenshot) { 'NO SCREENSHOT' }
                   elseif ($parts | Where-Object { -not $_.ShotConfirmed }) { 'CHECK SCREENSHOT' }
                   elseif ($res.S2 -and $res.S2.Count -eq 0) { 'REVIEW: SEARCH 2 RETURNED NO ROWS' } else { 'OK' })
    }
})
$failed = @($summary | Where-Object { $_.Status -like 'FAILED*' })
$check  = @($summary | Where-Object { $_.Status -notlike 'FAILED*' -and $_.Status -ne 'OK' })
$notRun = $Todo.Count - $summary.Count
$runFailed = [bool]($script:RunError -or $failed.Count -or $notRun -gt 0)
$overall = if ($runFailed) { 'FAILED - do not use as evidence' }
           elseif ($NoScreenshot) { 'TEST RUN (no screenshots) - do not use as evidence' }
           elseif ($check.Count) { "COMPLETED, BUT $($check.Count) ACCOUNT(S) NEED A CHECK - see the Status column above" } else { 'OK' }

Write-Host ''
Write-Banner 'RUN SUMMARY'
if ($summary.Count) { $summary | Format-Table -AutoSize | Out-String -Width 200 | Write-Host }
if ($script:RunError) { Write-Host "Run stopped: $($script:RunError)" -ForegroundColor Red }
if ($notRun -gt 0 -and $summary.Count) { Write-Host "$notRun account(s) were not reached." -ForegroundColor Red }

# ------------------------------------------------------------------------------ workbook
if ($summary.Count -and -not $script:RunError) {
    if ($runFailed) { $WorkbookOut = Join-Path $RunDir "FAILED_SvcAcct_Exclusion_Assessment_$RunId.xlsx" }
    elseif ($NoScreenshot) { $WorkbookOut = Join-Path $RunDir "TEST_SvcAcct_Exclusion_Assessment_$RunId.xlsx" }
    Write-Host 'Building the workbook in Excel (do not use Excel until this finishes)...'
    try { Build-Workbook }
    catch {
        Write-Host "Workbook build failed: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host $_.ScriptStackTrace -ForegroundColor Yellow
        Write-Host 'NOTHING IS LOST: the results and screenshots of this run are saved. Once the problem is fixed, rebuild the workbook without running Splunk again:' -ForegroundColor Yellow
        Write-Host ("    .\{0} -RebuildFrom '{1}'" -f (Split-Path -Leaf $PSCommandPath), $RunDir) -ForegroundColor Yellow
        $runFailed = $true; $overall = 'FAILED - the workbook could not be built'
    }
}
$wbOk = Test-Path -LiteralPath $WorkbookOut

Disable-KeepAwake
Write-Host ''
Write-Host ("OVERALL STATUS : {0}" -f $overall) -ForegroundColor $(if ($runFailed) { 'Red' } elseif ($check.Count) { 'Yellow' } else { 'Green' })
if ($wbOk) { Write-Host "Workbook       : $WorkbookOut" -ForegroundColor Green }
try { Stop-Transcript | Out-Null } catch { }

Write-Host "Working files (search text, results, screenshots) are kept in $WorkDir"
if ($wbOk -and -not $runFailed) { Write-Host 'Next: open the workbook, check every screenshot shows the Splunk search page, then complete the shaded cells.' }
Write-Host 'RUN FINISHED.' -ForegroundColor Green
}
