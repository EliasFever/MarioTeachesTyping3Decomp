extends FinalLevelState

class_name Part2State

var timeInState = 0

var messageTime = 0
var clickedPopup = false
var currMessage = 0
var messageDisplayed = false

var messagesArr = [
	"",
	"Hey it's me [wave amp=25.0 freq=13.0][color=skyblue][outline_size=5][outline_color=black]Billy C.[/outline_color][/outline_size][/color][/wave]",
	"It looks like you're\nin trouble, but I\nthink I can help.",
	"All these negative\nwords are giving\nhim more power.",
	"We need to type\npositive words to\nweaken him.",
	"But I see he has\ntaken control of\nyour keyboard...",
	"I have an idea!\nYou may not know it but I'm a bit of\na [rainbow]computer wiz[/rainbow].",
	"I'll hack the game\nand overwrite his\ncontrol!",
	"Then I'll convert\neverything you\ntype into positive\nwords!",
	"Hang on...",
	""
]
var messagesTimeArr = [0.5,3,4,4,4,4,5,4,4,2,2]
#var messagesTimeArr = [0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,3,2,2]

func enter():
	print("Enter Part2State")
	await get_tree().create_timer(0.1).timeout
	FinalLevelController.MarioSpeechBubbleLabel.text = ""
	FinalLevelController.ShowPopup()
	
func exit():
	pass

func update(delta):
	timeInState += delta
	
	if(clickedPopup):
		messageTime += delta
		if(!messageDisplayed):
			messageDisplayed = true
			FinalLevelController.BillyCSpeechBubble.DisplayMessage(messagesArr[currMessage])
			#print(messagesTimeArr[currMessage])
		if(messageTime >= messagesTimeArr[currMessage]):
			currMessage += 1
			messageTime = 0
			messageDisplayed = false
			if(currMessage == messagesArr.size()-2):
				print("final non blank message")
				FinalLevelController.InputController.MusSaxDrums.FadeOut()
			elif (currMessage >= messagesArr.size()):
				transitioned.emit(self, "Part3State")

func physics_update(delta):
	pass


func _on_button_popup_button_up():
	print("Clicked Popup")
	
	FinalLevelController.SFXSlideDown.play()
	
	FinalLevelController.InputController.MusAmbient.FadeOut()
	FinalLevelController.InputController.spawnGlitchStatic = false
	
	FinalLevelController.PopupAd.Shrink()
	await get_tree().create_timer(0.2).timeout
	
	FinalLevelController.BillyC.scale.x = 0
	FinalLevelController.BillyC.scale.y = 0
	FinalLevelController.BillyC.visible = true
	FinalLevelController.SFXSlideUp.play()
	
	FinalLevelController.BillyC.Grow()
	await get_tree().create_timer(0.2).timeout
	
	FinalLevelController.InputController.MusSaxDrums.play()
	
	await get_tree().create_timer(0.2).timeout
	
	clickedPopup = true


