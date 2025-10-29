extends Node

@export var PlayerNameLabel: Label
@export var TimeLabel: Label
@export var WPMLabel: Label
@export var ErrorsLabel: Label

@export var VideoPlayer: VideoStreamPlayer

var idle = false
var currVideoLength = 99

@export var Music: AudioStreamPlayer2D

@export var BlackFade: Node

@export var NewsPaper: Node


# Called when the node enters the scene tree for the first time.
func _ready():
	PlayerNameLabel.text = GlobalGameData.playerName
	TimeLabel.text = "Time: " + str(GlobalGameData.prevLevelTime)
	WPMLabel.text = "WPM: " + str(GlobalGameData.prevLevelWPM)
	ErrorsLabel.text = "Errors: " + str(GlobalGameData.prevLevelError)
	
	#TODO Remove
	#GlobalGameData.currentLevel = 4
	
	if(GlobalGameData.currentLevel == 4):
		NewsPaper.visible = true
	else:
		NewsPaper.visible = false
		Music.FadeIn()
		Music.play()
		
	ResultsVideo()
	
	BlackFade.FadeFromBlack()
	
	GlobalGameData.prevLevelWPM = 0
	GlobalGameData.prevLevelTime = 0
	GlobalGameData.prevLevelError = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):	
	if(!idle):
		if(VideoPlayer.stream_position > currVideoLength):
			idle = true
			#VideoPlayer.paused = true
			print("video done")
			#VideoPlayer.paused = false
			VideoPlayer.stream = load("res://Video/MTT/000Idle.ogv")
			VideoPlayer.loop = true
			VideoPlayer.play()
	pass

func ResultsVideo():
	VideoPlayer.stream = load("res://Video/MTT/020GoodJob.ogv")
	currVideoLength = 2.9
	
	if(GlobalGameData.currentLevel == 1):
		VideoPlayer.stream = load("res://Video/MTT/020GoodJob.ogv")
		currVideoLength = 2.9
	elif(GlobalGameData.currentLevel == 2):
		VideoPlayer.stream = load("res://Video/MTT/023ILike.ogv")
		currVideoLength = 3
	elif(GlobalGameData.currentLevel == 3):
		VideoPlayer.stream = load("res://Video/MTT/026MakeYouFeel.ogv")
		currVideoLength = 2.6
	elif(GlobalGameData.currentLevel == 4):
		VideoPlayer.stream = load("res://Video/MTT/029YourInThis.ogv")
		currVideoLength = 8
	
	VideoPlayer.loop = false
	VideoPlayer.play()

func _on_continue_button_button_up():
	if(GlobalGameData.currentLevel != 4):
		Music.FadeOut()
	VideoPlayer.paused = true
	BlackFade.FadeToBlack("res://Scenes/LevelSelect.tscn")
