# Data contract: Incidents (incidents.csv)

## Contract summary

| | |
|---|---|
| Provider | TBD |
| Delivery | CSV file, uploaded monthly |
| Filter | Incidents with no postmortem are excluded at load and counted in the load log |
| Grain | One row per incident |
| Keys | No id column (to decide) |
| Snapshot | Monthly; every row stamped with snapshot_month, appended, never overwritten |

## Data we receive

### incidents.csv

| Column | As described | Kept |
|---|---|---|
| IncidentTitle | string | Yes |
| StartedAs | string | Yes |
| CreatedDate | YYYY-MM-DDTHH:MM:SS.00000Z | Yes |
| OriginatingRpds | RPD:###### | Yes |
| Defcon | # word | Yes |
| Sbu |  | Yes |
| SIRRPDS |  | No |
| PostmortemsTitle |  | Yes |
| PostmortemsLinks | https://word.co.io/postmortem?id=#### , comma delimited | Yes |

## Cleansing rules

- Split PostmortemsLinks on commas and take id= from each URL.
- Split Defcon into a level and a label.
- Strip the RPD: prefix from OriginatingRpds.

## How we use it

- Incidents link to action items through the postmortem id (see the Postmortems page), and to teams through the action items' assignees.

## Metrics and risk drivers

No scoring item uses this source yet.

No scoring item uses incidents yet; they are kept for the incident-to-action-item link.

## Quality checks (every load)

- Row count vs. last month.
- Count of incidents excluded for having no postmortem.
- Count of postmortem ids with no matching action item.

## Known limitations

- No app or person field.

## Open questions

- There is no id column. Is there one, or which columns together identify one incident?
