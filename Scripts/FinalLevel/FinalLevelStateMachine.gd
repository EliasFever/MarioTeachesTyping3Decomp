extends Node

class_name FinalLevelStateMachine

@export var initial_state : FinalLevelState

@export var FinalLevelController: Node

var current_state : FinalLevelState
var states: Dictionary = {}

var ThisThingIsActive = false

func _ready():
	print("FinalLevelStateMachine _ready()")
	#print("&&&&&&&&&&&&&&")
	for child in get_children():
		if child is FinalLevelState:
			#print(child.name.to_lower())
			states[child.name.to_lower()] = child
			child.transitioned.connect(on_child_transition)
			child.FinalLevelController = FinalLevelController
			
	#print("&&&&&&&&&&&&&&")
	
	if(ThisThingIsActive):
		if initial_state:
			initial_state.enter()
			current_state = initial_state

func _process(delta):
	if current_state:
		current_state.update(delta)

func _physics_process(delta):
	if current_state:
		current_state.physics_update(delta)

func on_child_transition(state, new_state_name):
	#print("---")
	#print("on_child_transition")
	#print("current_state: " + str(current_state))
	#print("new_state_name: " + str(new_state_name))
	#print("---")
	
	if state != current_state:
		return
	
	var new_state = states.get(new_state_name.to_lower())
	
	#print("++++++")
	#print("new_state: " + str(new_state))
	#print("++++++")
	
	if !new_state:
		return
	
	if current_state:
		current_state.exit()
	
	current_state = new_state
	new_state.enter()
	
	#new_state.enter()
	#current_state = new_state
	
