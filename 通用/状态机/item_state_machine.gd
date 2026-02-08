class_name GashaponStateMachine
extends Node

@export var base_state:GashaponState

var current_state:GashaponState

var all_state:= {}

func set_all_state(item_ui:Gashapon) -> void:
	for state in self.get_children():
		if state is not GashaponState:
			return
		
		all_state[state.state] = state
		state.transition_requested.connect(_on_transition_requested)
		state.target = item_ui
	
	if base_state:
		base_state.enter()
		current_state = base_state


func on_gui_inpot(event:InputEvent) -> void:
	if current_state:
		current_state.on_gui_inpot(event)

func on_inpot(event:InputEvent) -> void:
	if current_state:
		current_state.on_inpot(event)

func mouse_enter() -> void:
	if current_state:
		current_state.mouse_enter()

func mouse_exit() -> void:
	if current_state:
		current_state.mouse_exit()

func _on_transition_requested(from:GashaponState,to:GashaponState.states) -> void:
	if from != current_state:
		return
	
	var new_state :GashaponState = all_state[to]
	
	if not new_state:
		return
	
	if current_state:
		current_state.exit()
	
	new_state.enter()
	current_state = new_state
	
	new_state.post_enter()
