extends Node

@export var InputController: Node
@export var FinalLevelController: Node

var visibleChars = 0

var currLetterTime = 0
var maxLetterTime = 0.03

@export var textFilePath: String # "res://Text/billyCDialogue.json"

var currMessageWaitTime = 0
var maxMessageWaitTime = 0
var currMessage = 0

var active = false

var messagesArr = []

class JsonMessage:
	var text
	var waitTime
	var flag
	var autoProceed


# Called when the node enters the scene tree for the first time.
func _ready():
	var file = FileAccess.open(textFilePath, FileAccess.READ)
	
	var fileText =  file.get_as_text()
	#print(fileText)
	
	var jsonString = fileText
	var json = JSON.new()
	var parseResult = json.parse(fileText)
	var data = json.get_data()
	
	var i = 0
	while(i < data.lines.size()):
		var myMessage = JsonMessage.new()
		myMessage.text = data.lines[i].text
		myMessage.waitTime = data.lines[i].waitTime
		myMessage.flag = data.lines[i].flag
		myMessage.autoProceed = data.lines[i].autoProceed
		messagesArr.append(myMessage)
		i+=1


func StartMessages():
	await get_tree().create_timer(0.25).timeout
	active = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(active):
		currLetterTime = currLetterTime + delta
		if(currLetterTime >= maxLetterTime):
			currLetterTime = 0
			visibleChars = visibleChars + 1
			$RichTextLabel.visible_characters = visibleChars
		
			currMessageWaitTime += delta
			if(currMessageWaitTime >= maxMessageWaitTime):
				if(currMessage < messagesArr.size()):
					#print(messagesArr[currMessage])
					if(messagesArr[currMessage].autoProceed):
						NextMessage()
				else:
					#print("DONE-----------------------------")
					self.visible = false

func NextMessage():
	#print("NEXT-----------------------------")
	visibleChars = 0
	$RichTextLabel.visible_characters = visibleChars
	currMessageWaitTime = 0
	
	maxMessageWaitTime = messagesArr[currMessage].waitTime
	$RichTextLabel.text = messagesArr[currMessage].text.replace("PLAYERNAME", GlobalGameData.playerName)
	
	if(messagesArr[currMessage].text.length() > 0):
		self.visible = true
	else:
		self.visible = false

	if(messagesArr[currMessage].flag == 1):
		FinalLevelController.StartPositivity()
		
	if(messagesArr[currMessage].flag == 2):
		FinalLevelController.StartNegativity()
		
	#print(messagesArr[currMessage].waitTime)
	#print(messagesArr[currMessage].text)
	currMessage += 1

func proceed():
	NextMessage()
