**Iteration 1 data dictionary**

Files: iteration_1_anonymized.csv (raw response) and iteration_1_scored.csv (reverse-coded responses).

24 submitted questionnaire responses; adaptive n = 13, static n = 11. This file does not establish enrollment or dropout counts, or which responses were included in the manuscript analysis.

| Field | Description |
|---|---|
| participant_id | Newly assigned release-specific identifier; rows shuffled before assignment. |
| condition | adaptive = EXP prefix; static = CTRL prefix in original validation codes. |
| age_group | Age grouped into 18–24 and 25–28 years. |
| Q01 | 1. To what extent did the NPCs hold your attention? |
| Q02 | 2. To what extent did you feel you feel focused on interacting with or observing the NPCs? |
| Q03 | 3. How much effort did you put into understanding or responding to the NPCs? |
| Q04 | 4. Did you feel that you were trying your best to interact effectively with the NPCs? |
| Q05 | 5. To what extent did you lose track of time while interacting the NPCs? |
| Q06 | 6. To what extent did you feel consciously aware of being in the real world while talking to or interacting with NPCs? |
| Q07 | 7. To what extent did interacting with NPCs help you forget about your everyday concerns? |
| Q08 | 8. To what extent were you aware of yourself in your surroundings while engaged with NPCs? |
| Q09 | 9.  To what extent did you notice real-world events taking place around you while focused on NPCs? |
| Q10 | 10.  Did you feel the urge at any point to step away from interacting with NPCs to check what was happening around you? |
| Q11 | 11.  To what extent did you feel that you were meaningfully interacting with the NPCs? |
| Q12 | 12.  To what extent did you feel as though you were in the same world/space as the NPCs? |
| Q13 | 13.  To what extent did NPC interactions feel like genuine social experiences rather than pre-programmed events? |
| Q14 | 14.  To what extent was your sense of being present with the NPCs stronger than your sense of being in the real world? |
| Q15 | 15.  At any point, did you become so involved in interacting with NPCs that you forgot you were using buttons/controls? |
| Q16 | 16.  To what extent did you feel that NPC responses and behaviors were shaped by your own choices and will? |
| Q17 | 17.  To what extent did you find reading, persuading, or interacting with the NPCs challenging? |
| Q18 | 18.  Were there any times during interactions with NPCs where you felt like giving up? |
| Q19 | 19.  To what extent did you feel motivated to continue interacting with or helping the NPCs? |
| Q20 | 20.  To what extent did you find it difficult to predict how the NPCs would respond? |
| Q21 | 21.  To what extent did you feel that your interactions with NPCs helped you make progress in the game? |
| Q22 | 22.  How well do you think you handled your relationships/interactions with the NPCs? |
| Q23 | 23.  To what extent did you feel emotionally attached to any of the NPCs? |
| Q24 | 24.  To what extent were you interested in seeing how the NPCs' personal stories or reactions would progress? |
| Q25 | 25.  How much did you want to achieve a positive outcome or "win" the approval of the NPCs? |
| Q26 | 26.  Were you in suspense about how NPCs would react to your choices or whether relationships would succeed/fail? |
| Q27 | 27.  At any point, did you find yourself so involved that you wanted to speak to the NPCs out loud as if they were real? |
| Q28 | 28.  To what extent did you enjoy the visual design, animations, and dialogue of the NPCs? |
| Q29 | 29.  How much would you say you enjoyed interacting with the NPCs overall? |
| Q30 | 30.  When the interaction or game ended, were you disappointed that you could no longer talk to/be around the NPCs? |
| Q31 | 31.  Would you like to interact with these NPCs again in the future? |
| Q32 | 32.  Overall, how immersed did you feel during the game? |

**Response coding**
All questionnaire values are unchanged from the source workbook. Observed values for Q01–Q31 are 1–7; observed values for Q32 are 5–10. These are observed ranges, not independently verified instrument scale endpoints. No reverse scoring, normalization, imputation, or computed scores have been applied to the raw anonymized file. No questionnaire values are missing. Scoring and analysis inclusion rules should be checked against the manuscript and analysis protocol.

**Reverse scoring**
Q06, Q08, Q09, Q10 and Q18 were reverse-scored in the original analysis. In iteration_1_scored.csv, these five items are transformed using 8 - raw response on the 1–7 scale. All other fields, including Q32, remain unchanged. Both files use the same participant identifiers and row order. Do not reverse-score the scored file again. No composite scores or normalization have been applied.
**Privacy transformations**
Original timestamps and validation codes were removed. Age was generalized and rows were shuffled; new identifiers are not the original validation codes. No linkage key is included. The dataset contains individual response patterns; disclosure risk is not eliminated. Release requires confirmation that public sharing is within consent and applicable ethics approval.

### IEQ Composite Scoring

- Q01–Q31 are used to calculate the IEQ composite score.
- Q06, Q08, Q09, Q10, and Q18 are reverse-scored using 8 minus the original response.
- Q32 is treated as a separate overall immersion rating and is excluded from the IEQ composite score.
