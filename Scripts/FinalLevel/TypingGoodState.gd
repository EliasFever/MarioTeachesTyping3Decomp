extends FinalLevelState

class_name TypingGoodState

var timeInState = 0

var toggleTimeCurr = 0
var toggleTimeMax = 8
var toggle = true

func enter():
	print("Enter TypingGoodState")
	#FinalLevelController.MarioSpeechBubbleLabel.text = "Yes... keep typing..."
	
	FinalLevelController.PlayVideo("res://Video/MTT/036Exactly2.ogv", 3.4)
	
	pass
	
func exit():
	FinalLevelController.TryTypingLabel.visible = false
	pass

func update(delta):
	timeInState += delta
	
	if(timeInState > 4):
		toggleTimeCurr += delta
		if(toggleTimeCurr >= toggleTimeMax):
			toggleTimeCurr = 0
			if(toggle):
				#FinalLevelController.MarioSpeechBubbleLabel.text = "Don't even think about typing something else..."
				FinalLevelController.PlayVideo("res://Video/MTT/035DontThink.ogv", 3)
			else:
				#FinalLevelController.MarioSpeechBubbleLabel.text = "Keep type these words..."
				FinalLevelController.PlayVideo("res://Video/MTT/032KeepTyping.ogv", 2.1)
			toggle = !toggle
	if(timeInState > 45):
		FinalLevelController.TryTypingLabel.visible = true
		FinalLevelController.TryTypingLabel.shouldMove = true
	
	if(FinalLevelController.InputController.errors >= 15):
		transitioned.emit(self, "TypingBadState")
		
	#if(timeInState > 8):
	#	transitioned.emit(self, "Part1State")

func physics_update(delta):
	pass
