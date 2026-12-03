# Implementation Notes

## 1. Overview

The adaptive finite state machine (FSM) mechanism was implemented using GDScript in the Godot Engine. The mechanism models non-player character (NPC) emotional states based on accumulated player interactions.

The core AffinityManager implementation remained unchanged across both research iterations, while the experimental configuration and supporting game systems were revised.

## 2. AffinityManager

File: `scripts/AffinityManager.gd`

The AffinityManager is responsible for:

- Maintaining individual NPC affinity scores.
- Updating affinity scores based on player interactions.
- Restricting affinity scores to a range of 0 to 100.
- Determining NPC emotional states using predefined thresholds.
- Synchronizing NPC emotional states with GameState.
- Emitting signals following affinity updates.
- Providing state transition logs when debug mode is enabled.

Each NPC begins with an affinity score of 50 and a neutral emotional state.

### Emotional State Thresholds

| Emotional State | Affinity Score |
|---|---|
| Annoyed | 0-29 |
| Neutral | 30-70 |
| Friendly | 71-100 |

In the adaptive condition, emotional states are determined by accumulated affinity scores.

In the static condition, the emotional state remains neutral regardless of the accumulated affinity score.

The mechanism is deterministic and rule-based. It does not require machine learning, model training, or external AI services.

## 3. Iteration 1

File: `scripts/iteration_1/GameState.gd`

The first iteration supports two experimental conditions:

- Static NPC behavior
- Adaptive NPC behavior

The condition assignment function uses random assignment with an approximately equal probability of selecting either condition.

GameState stores the assigned condition, NPC emotional states, interaction counts, and interaction history variables.

## 4. Iteration 2

File: `scripts/iteration_2/GameState.gd`

The second iteration uses an adaptive-only configuration through the FORCE_ADAPTIVE_BUILD constant.

The core affinity accumulation mechanism and emotional state thresholds remain unchanged.

The revised GameState implementation also includes integration with SessionLogger for recording choice events and a randomization function for gossip content.

## 5. External Dependencies

The supplied scripts were extracted from the research game prototype and reference other game systems.

These dependencies include:

- GameState: experimental condition and NPC state management.
- TimeManager: in-game day and interaction interval tracking.
- SessionLogger: choice event logging in Iteration 2.
- Dialogue and gameplay systems: invocation of affinity updates and use of NPC emotional states.

The AffinityManager receives affinity adjustment values from external gameplay and dialogue systems. The supplied script does not independently define the weights associated with individual player actions.

## 6. Scope and Reproducibility

The supplied scripts document the core adaptive FSM mechanism and experimental condition management used in the research prototype.

They are provided as supporting implementation materials rather than a standalone executable Godot project.

The complete game environment, dialogue content, graphical assets, and additional gameplay systems are outside the scope of these supplied scripts.
