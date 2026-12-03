# Affinity Scoring and Interaction Rules

## 1. Overview

The affinity mechanism uses predefined numerical adjustments embedded
within gameplay and dialogue branches. These adjustments represent
the relationship consequences of player interactions with NPCs.

Each NPC begins with an affinity score of 50. Scores accumulate
throughout gameplay and are restricted to a range of 0 to 100.

## 2. Implemented Affinity Weights

The following table summarizes affinity adjustment values identified
in the supplied Luca and Zera dialogue implementations.

| Adjustment | Example interaction context |
|---|---|
| +20 | Quest or assignment completion |
| +15 | Relationship repair through meaningful assistance |
| +5 | Friendly first meeting, apology, or assignment decisions |
| +3 | Empathetic responses, certain gifts, and social activities |
| +2 | Supportive responses, companionship, and neutral-state gifts |
| +1 | Minor positive conversational interactions |
| 0 | Dialogue branches without explicit affinity adjustments |
| -1 | Minor rejection or conversational disengagement |
| -2 | Walking away or ignoring an NPC in specific branches |
| -5 | Declining relationship repair or certain commitments |
| -10 | Explicitly rude first interaction with Luca |

Affinity adjustments are context-dependent. Multiple adjustments
may occur within a single dialogue sequence.

The values are predefined design parameters rather than learned
or dynamically optimized weights.

## 3. Emotional State Determination

| State | Affinity Range |
|---|---|
| Annoyed | 0-29 |
| Neutral | 30-70 |
| Friendly | 71-100 |

In the adaptive condition, the accumulated affinity score determines
the NPC's emotional state.

In the static condition, the FSM state remains neutral regardless
of the accumulated affinity score.

## 4. Interaction History

Interaction history is tracked using the number of conversations
and the number of in-game days since the previous conversation.

Adaptive-only dialogue branches include:

- Absence recognition after at least three in-game days without
  a conversation.
- Consistency recognition after at least three conversations
  when the NPC is in the friendly state.

These mechanisms provide contextual acknowledgment of previous
player interactions.

## 5. Relationship Repair

Selected narrative branches provide opportunities to repair
relationships following neglected commitments.

The implemented repair adjustments include:

- Apology: +5
- Meaningful assistance: +15
- Declining repair assistance: -5

Repair availability depends on narrative progression, previous
choices, affinity values, and quest flags.

## 6. Interaction Restrictions

Daily interaction gates limit repeated affinity-generating
conversations.

Luca has an additional night interaction gate during Days 4-9.

Gift interactions are restricted to once per NPC per in-game day.

Gift-related affinity adjustments depend on the NPC emotional state:

- Neutral: +2
- Friendly: +3
- Annoyed: +3

## 7. Narrative Ending Selection

Narrative endings are determined using the difference between
the raw affinity scores of Zera and Luca.

| Condition | Ending |
|---|---|
| Zera leads by at least 11 points | Social Butterfly |
| Luca leads by at least 11 points | Academic Grind |
| Absolute difference is 10 points or less | Balancing Act |

The ending selection logic uses raw affinity scores rather than
FSM states, allowing both experimental conditions to access the
same ending selection mechanism.

## 8. Experimental Condition Distinction

Both experimental conditions retain the underlying affinity
accumulation and affinity-based narrative routing mechanisms.

The adaptive condition enables emotional state transitions,
state-dependent dialogue branches, and adaptive-only recognition
of interaction history.

The static condition maintains a fixed neutral FSM state.

Certain dialogue choices and affinity adjustments are
state-dependent.

## 9. Documentation Scope

This document summarizes rules identified in the supplied NPC
dialogue scripts and narrative ending implementation.

It is not an exhaustive inventory of all gameplay scripts or
affinity-generating events in the complete game prototype.

The full narrative dialogue content is not reproduced here.
