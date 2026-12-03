extends Node

# ==================================================================
# AFFINITY MANAGER - tracks NPC affinity scores, derives FSM state,
# and syncs the result into GameState for dialogue conditionals
# ==================================================================

signal affinity_changed(npc_id: String, new_score: int, new_state: String, delta: int)

var scores: Dictionary = {
	"luca": 50,
	"zera": 50,
}

var previous_states: Dictionary = {
	"luca": "neutral",
	"zera": "neutral",
}

const FRIENDLY_THRESHOLD := 71
const ANNOYED_THRESHOLD := 29

func add_affinity(npc_id: String, amount: int) -> void:
	if not scores.has(npc_id):
		scores[npc_id] = 50
	if not previous_states.has(npc_id):
		previous_states[npc_id] = "neutral"
		
	var old_score = scores[npc_id]
	scores[npc_id] = clamp(scores[npc_id] + amount, 0, 100)
	
	var new_state := get_fsm_state(npc_id)
	if GameState.debug_mode:
		print("[Affinity] %s: %d -> %d (%+d) | State: %s" % [npc_id.capitalize(), old_score, scores[npc_id], amount, new_state])
	
	# FSM transition log - only fires when the state actually changes
	if previous_states.get(npc_id, "neutral") != new_state:
		if GameState.debug_mode:
			print ("[FSM] %s transitioned: %s -> %s (score: %d)" % [npc_id.capitalize(), previous_states[npc_id], new_state, scores[npc_id]])
		previous_states[npc_id] = new_state
		
	affinity_changed.emit(npc_id, scores[npc_id], new_state, amount)
	_sync_to_game_state(npc_id, new_state)
	

func get_score(npc_id: String) -> int:
	return scores.get(npc_id, 50)
	
func get_fsm_state(npc_id: String) -> String:
	if not GameState.is_adaptive():
		return "neutral"
		
	var score = get_score(npc_id)
	if score >= FRIENDLY_THRESHOLD:
		return "friendly"
	elif score <= ANNOYED_THRESHOLD:
		return "annoyed"
	else:
		return "neutral"
	
func _sync_to_game_state(npc_id: String, state: String) -> void:
	match npc_id:
		"luca":
			GameState.luca_fsm_state = state
		"zera":
			GameState.zera_fsm_state = state

func debug_set_score(npc_id: String, value: int) -> void:
	if not GameState.debug_mode:
		return
	scores[npc_id] = clamp(value, 0, 100)
	var new_state := get_fsm_state(npc_id)
	previous_states[npc_id] = new_state
	_sync_to_game_state(npc_id, new_state)
