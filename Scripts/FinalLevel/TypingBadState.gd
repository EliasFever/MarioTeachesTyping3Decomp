extends FinalLevelState

class_name TypingBadState

var proceed = false

var charsTypedSinceNegative = 0
var timeInState = 0

var sequencePart = 0
var partStarted = false
var timeInPart = 0
var charsTypedAtStartOfPart = 0

func enter():
	print("Enter TypingBadState")
	FinalLevelController.TryTypingLabel.visible = false
	pass
	
func exit():
	pass

func update(delta):
	timeInState += delta
	timeInPart += delta
	
	match sequencePart:
		0:
			Part0()
		1:
			Part1()
		2:
			Part2()
		3:
			Part3()

func physics_update(delta):
	pass

func Part0():
	if(!partStarted):
		print("Start Part0")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		#FinalLevelController.MarioSpeechBubbleLabel.text = "zrrt... Stop making mistakes... I thought you were a better typist by now."
		FinalLevelController.PlayVideo("res://Video/MTT/048Mistakes.ogv", 7)
	else:
		if(timeInPart >= 4):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part1():
	if(!partStarted):
		print("Start Part1")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		#FinalLevelController.MarioSpeechBubbleLabel.text = "I guess I'll just have to correct all your mistakes as you type."
	else:
		if(timeInPart >= 3):
			sequencePart += 1
			timeInPart = 0
			partStarted = false
			
func Part2():
	if(!partStarted):
		print("Start Part2")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		FinalLevelController.MarioSpeechBubbleLabel.text = ""
		FinalLevelController.StartNegativity()
	else:
		if(timeInPart >= 1):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part3():
	if(!partStarted):
		print("Start Part3")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
	else:
		if((timeInPart >= 4 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 5) or timeInPart >= 15):
			sequencePart += 1
			timeInPart = 0
			partStarted = false
			transitioned.emit(self, "Part1State")
