## Global state machine for any purpose.
class_name StateMachine extends Node

#region Variables


## The current state used.
var current: State

## The previous state used.
var previous: State

## The state the player starts with.
@export var default_state: State


#endregion

#region Main loop


func _ready():
	for state: State in get_children():
		state.target = get_parent()
		state.machine = self

	if default_state != null:
		change(default_state)


#endregion

#region Functions


func change(state: State):
	previous = current
	current = state

	if previous != null:
		previous.exit()
	
	if current != state: return # we mightve interfered from exit

	current.enter()


func call_state_func(variable: String, args: Array) -> bool:
	if current == null: return false
	if typeof(current.get(variable)) != TYPE_CALLABLE: return false

	current.callv(variable, args)
	return true


func call_all_state_func(variable: String, args: Array):
	if current == null: return

	for state: State in get_children():
		if typeof(state.get(variable)) != TYPE_CALLABLE: continue
		state.callv(variable, args)


#endregion
