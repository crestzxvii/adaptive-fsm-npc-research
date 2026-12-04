# Iteration 2 Session Logs — Data Dictionary

## Scope and inclusion

The original workbook contains 672 log entries across 38 unique session codes. The shared dataset contains 515 entries from the 12 sessions matched to the 12 completed Iteration 2 questionnaires. Two questionnaire validation-code fields contained additional text; the embedded codes were extracted for matching. All 12 matched sessions contain Day 14 records. One other session reached Day 14 but did not match a questionnaire respondent and was excluded. The remaining unmatched sessions are outside the scope of this dataset; their participant identity and completion status are not established. Session counts must not be interpreted as unique recruitment or dropout counts.

## Variables

| Column | Description |
|---|---|
| participant_id | Anonymous identifier matching the shared Iteration 2 questionnaire dataset. |
| seq | Original event sequence number within the session. |
| day | In-game day. |
| clock | In-game time, converted from spreadsheet time fractions to HH:MM:SS. |
| npc | NPC identifier (zera or luca), SNAPSHOT, or EVENT. |
| delta | Requested affinity adjustment, where recorded. |
| score | Recorded affinity score for NPC updates; paired NPC scores for SNAPSHOT rows. |
| state | Recorded NPC emotional state or event label for EVENT rows. |
| transition | Recorded emotional state transition, where present. |

Blank fields indicate that no value was recorded for that field; they are not imputed as zero.

## Anonymization and preservation

Real-world receipt timestamps and original session codes were removed. Anonymous participant IDs were matched to the existing questionnaire CSV using the complete retained response vector, which was unique for each of the 12 respondents. Rows are grouped by anonymous participant ID and sorted by sequence number, preserving original relative order for ties. All matched entries are retained, including two excess occurrences of repeated within-session sequence numbers; no deduplication or imputation was performed. Original source records remain private.

## Descriptive verification

The shared dataset includes 190 Zera affinity updates, 133 Luca affinity updates, 168 snapshots and 24 event records. There are 20 recorded neutral-to-friendly and two friendly-to-neutral transitions, with no recorded transitions involving the annoyed state. These are counts of retained log records, not independent participant observations or evidence of all possible state transitions. They have not yet been reconciled with the manuscript's reported session-log statistics.

The logs support inspection of recorded behavior, but do not independently establish complete event capture, runtime correctness, or the number of recruited participants.
