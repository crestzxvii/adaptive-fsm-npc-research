extends Node

# ======================================================================
# GAME STATE - global reference for dialogue conditionals & saves
# Dialogue Manager reads these directly, e.g. game_state.luc_fsm_state
# ======================================================================

const FORCE_ADAPTIVE_BUILD := true

# ⚠⚠ EXPORT CHECKLIST: set this to false before ANY real/pilot build.
# true = F6 auto-starts clock + skips consent + enables debug_force_condition.
# Leaving it true during data collection silently invalidates results.
var debug_mode: bool = false
var playtime: float = 0.0

# --- NPC FSM states (synced by AffinityManager) ----
var luca_fsm_state: String = "neutral"
var zera_fsm_state: String = "neutral"

# --- track since when talk ---
var luca_last_talked_day: int = 0
var luca_days_since_talked: int = 0
var zera_last_talked_day: int = 0
var zera_days_since_talked: int = 0

# --- track NPCs interaction count ---
var zera_talk_count: int = 0
var luca_talk_count: int = 0

# --- Quest / story flags ---
var study_partner_choice_result: String = ""

#  --- Experiment condition (set once on consent) ---
enum Condition { STATIC, ADAPTIVE }
var condition: Condition = Condition.STATIC

# ⚠⚠ EXPORT CHECKLIST: set this to "" before ANY real/pilot build.
# Pins the condition for deterministic testing (only active when debug_mode = true).
# "" = off (random assignment) · "adaptive" · "static"
# Left set during collection = everyone gets the same condition = data invalid.
var debug_force_condition: String = ""  # "" = off, "adaptive, "static"

func _ready() -> void:
	randomize()
	if FORCE_ADAPTIVE_BUILD:
		condition = Condition.ADAPTIVE
		print("[GameState] Iteration 2 build: ADAPTIVE only")
	elif debug_mode and debug_force_condition != "":
		condition = Condition.ADAPTIVE if debug_force_condition == "adaptive" else Condition.STATIC
		print("[GameState] ⚠ CONDITION FORCED: %s" % debug_force_condition.to_upper())
		
func assign_condition() -> void:
	if FORCE_ADAPTIVE_BUILD:
		condition = Condition.ADAPTIVE
		return
	if debug_mode and debug_force_condition != "":
		print("[GameState] ⚠ Assignment skipped — condition is forced")
		return
	condition = Condition.ADAPTIVE if randf() > 0.5 else Condition.STATIC
	print("[GameState] Condition: %s" % ("ADAPTIVE" if is_adaptive() else "STATIC"))

# --- calculate gap ---
func check_and_stamp(npc_id: String) -> void:
	var today: int = TimeManager.current_day
	if npc_id == "zera":
		zera_days_since_talked = today - zera_last_talked_day
		zera_last_talked_day = today
		zera_talk_count += 1
	elif npc_id == "luca":
		luca_days_since_talked = today - luca_last_talked_day
		luca_last_talked_day = today
		luca_talk_count += 1

func is_adaptive() -> bool:
	return condition == Condition.ADAPTIVE

func set_choice_result(result: String) -> void:
	study_partner_choice_result = result
	SessionLogger.mark("choice=" + result)
	if debug_mode:
		print("[GameState] Choice result: %s" % result)

var gossip_roll: int = 0

func roll_gossip(count: int) -> void:
	gossip_roll = randi() % count

# --- Validation code ---
var validation_code: String = ""

func generate_validation_code() -> String:
	# only generate once per playthrough
	if validation_code != "":
		return validation_code
		
	var prefix := "IT2" if FORCE_ADAPTIVE_BUILD else ("EXP" if is_adaptive() else "CTRL")
	
	var chars := "ABCDEFGHJKLMNPQRSTUVWXYZ23456789" # no confusing 0/O/1/I
	var suffix := ""
	for i in range(4):
		suffix += chars[randi() % chars.length()]
	
	validation_code = "%s-%s" % [prefix, suffix]
	if debug_mode:
		print("[GameState] Validation code: %s" % validation_code)
	return validation_code
