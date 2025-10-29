extends Node

@export var SFXSaxSounds: Array[AudioStreamPlayer2D]
@export var SFXSaxLast: AudioStreamPlayer2D

@export var BillyC: Node

var visibleChars = 0

var currLetterTime = 0
var maxLetterTime = 0.03

var active = false

var currentMessageText = ""
var currentMessageTextSansBBCode = ""

var rng = RandomNumberGenerator.new()

var last = false

var mute = false
var bounceToLetters = true

#var saxIndex = 0
#var saxUp = true

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func StartMessages():
	print("StartMessages()")
	#await get_tree().create_timer(0.25).timeout
	active = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(active):
		currLetterTime = currLetterTime + delta
		if(currLetterTime >= maxLetterTime):
			currLetterTime = 0
			visibleChars = visibleChars + 1
			$RichTextLabel.visible_characters = visibleChars
			if(visibleChars < currentMessageTextSansBBCode.length()):
				#print(currentMessageTextSansBBCode[visibleChars])
				#if(currentMessageTextSansBBCode[visibleChars] == " "):
				if(visibleChars == currentMessageTextSansBBCode.length()-1 && last):
					if(!mute):
						last = false
						#SFXSaxLast.play()
				elif(visibleChars % 3 == 0):
					if(!mute):
						var ranNum = rng.randi_range(0,SFXSaxSounds.size()-1)
						SFXSaxSounds[ranNum].play()
		
		if(visibleChars >= currentMessageTextSansBBCode.length()):
			if(bounceToLetters):
				BillyC.EndSpeaking()

func DisplayMessage(newMessage):
	#print("DisplayMessage()")
	#print(newMessage)
	active = true
	visibleChars = 0
	currentMessageText = newMessage
	$RichTextLabel.text = currentMessageText
	$RichTextLabel.visible_characters = visibleChars
	currentMessageTextSansBBCode = $RichTextLabel.get_parsed_text()
	
	if(bounceToLetters):
		BillyC.StartSpeaking()
	
	if(currentMessageText.length() > 0):
		self.visible = true
	else:
		self.visible = false
	#print("done DisplayMessage()")
