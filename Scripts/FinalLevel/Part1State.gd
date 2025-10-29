extends FinalLevelState

class_name Part1State

var timeInState = 0

func enter():
	print("Enter Part1State")
	await get_tree().create_timer(1).timeout
	#FinalLevelController.MarioSpeechBubbleLabel.text = "These words... I love them..."
	FinalLevelController.PlayVideo("res://Video/MTT/047LoveThese.ogv", 4)
	pass
	
func exit():
	pass

func update(delta):
	timeInState += delta
	if(timeInState > 5):
		transitioned.emit(self, "Part2State")
		pass

func physics_update(delta):
	pass
