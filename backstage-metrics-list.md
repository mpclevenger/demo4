Connect-ExchangeOnline

$results = foreach ($e in Get-Content .\emails.txt) {

    # Attempt 1: regular AD group
    $g = Get-ADGroup -Filter "mail -eq '$e' -or proxyAddresses -eq 'smtp:$e'"
    if ($g) {
        Get-ADGroupMember $g -Recursive |
            Get-ADObject -Properties displayName, mail |
            ForEach-Object { [pscustomobject]@{ List = $e; Type = 'AD group'; Name = $_.displayName; Email = $_.mail } }
        continue
    }

    $r = Get-Recipient -Identity $e -ErrorAction SilentlyContinue

    # Attempt 2: dynamic distribution list
    if ($r.RecipientTypeDetails -eq 'DynamicDistributionGroup') {
        Get-DynamicDistributionGroupMember -Identity $e -ResultSize Unlimited |
            ForEach-Object { [pscustomobject]@{ List = $e; Type = 'Dynamic distribution list'; Name = $_.DisplayName; Email = $_.PrimarySmtpAddress } }
        continue
    }

    # Attempt 3: shared mailbox (who has Full Access)
    if ($r.RecipientTypeDetails -eq 'SharedMailbox') {
        Get-MailboxPermission -Identity $e |
            Where-Object { $_.AccessRights -like '*FullAccess*' -and -not $_.IsInherited -and $_.User -notlike 'NT AUTHORITY\*' } |
            ForEach-Object {
                $u = Get-Recipient -Identity $_.User -ErrorAction SilentlyContinue
                [pscustomobject]@{ List = $e; Type = 'Shared mailbox'; Name = $u.DisplayName; Email = $u.PrimarySmtpAddress }
            }
        continue
    }

    # Anything else: show what Exchange says it is, or Not found
    $type = if ($r) { [string]$r.RecipientTypeDetails } else { 'Not found' }
    [pscustomobject]@{ List = $e; Type = $type; Name = ''; Email = '' }
}
$results | Export-Csv .\dl_members.csv -NoTypeInformation