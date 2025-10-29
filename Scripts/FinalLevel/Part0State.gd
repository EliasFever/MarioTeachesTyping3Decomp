extends FinalLevelState

class_name Part0State

var timeInState = 0

func enter():
	print("enter Part0State")
	
	#FinalLevelController.MarioSpeechBubbleLabel.text = "Welcome to the final lesson. I want you to type these words..."
	
	pass
	
func exit():
	print("exit Part0State")
	pass

func update(delta):
	#print("update Part0State")
	timeInState += delta
	if(FinalLevelController.InputController.totalCharsTyped > FinalLevelController.InputController.textStartOffset + 15 && timeInState > 10):
		#print("next state")
		
		if(FinalLevelController.InputController.errors >= 15):
			transitioned.emit(self, "TypingBadState")
		else:
			transitioned.emit(self, "TypingGoodState")
	
	pass

func physics_update(delta):
	pass
