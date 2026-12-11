# Data contract: Postmortems

## Contract summary

| | |
|---|---|
| Provider | No separate feed; built from incidents.csv and action_items.csv |
| Delivery | Derived at load from the two files above |
| Grain | One row per postmortem; one row per incident + postmortem pair |
| Keys | The postmortem number in PostmortemsLinks (after id=) and PostmortemLink (after Postmortem:); confirmed to be the same |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### From incidents.csv

| Column | As described | Kept |
|---|---|---|
| PostmortemsTitle |  | Yes |
| PostmortemsLinks | https://word.co.io/postmortem?id=#### , comma delimited | Yes |

### From action_items.csv

| Column | As described | Kept |
|---|---|---|
| PostmortemLink | =HYPERLINK("https://...","Postmortem:####") | Yes |
| PostmortemTitle | string | Yes |

## Cleansing rules

- From incidents.csv: split PostmortemsLinks on commas and take id= from each URL; take the title from PostmortemsTitle.
- From action_items.csv: take the id from the text after ':' in the PostmortemLink hyperlink formula; take the title from PostmortemTitle.
- Combine both sources into one POSTMORTEM row per id; keep the link from the incident file.
- Record each incident-to-postmortem pair in INCIDENT_POSTMORTEM (an incident can have several postmortems).

## How we use it

- The bridge between incidents and action items: incident -> postmortem -> action items -> assignees -> team.
- Gives each incident a team, since the incident file has no app or person field.

## Metrics and risk drivers

No scoring item uses this source yet.

No scoring item uses postmortems directly; they make the incident-to-team link possible.

## Quality checks (every load)

- Count of postmortem ids found in action items but not in incidents, and the reverse.
- Count of postmortem ids whose title differs between the two files.
- Count of postmortems with no action items (their incidents get no team).

## Known limitations

- Incidents without a postmortem are excluded at load, so postmortem coverage (how many incidents get one) cannot be measured from this data.

## Open questions

- Is there a postmortem export or system we could pull directly (author, dates, status)?
