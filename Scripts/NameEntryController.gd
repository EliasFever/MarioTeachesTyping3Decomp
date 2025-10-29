extends Node

@export var NameEntry: LineEdit
@export var WarningLabel: Label
@export var SFXBuzz: AudioStreamPlayer2D
@export var SFXWaltuh: AudioStreamPlayer2D
@export var SFXZucchini: AudioStreamPlayer2D
@export var SFXBee: AudioStreamPlayer2D

@export var VideoPlayer: VideoStreamPlayer

var idle = false
var disableInput = false
var currVideoLength = 99

var OSUsername = ""

var badNames = ["mario", "luigi", "peach", "wario", "waluigi", "bowser", "toad", "rosalina", "donkeykong", "yoshi"]

var funnyNames = ["saul", "walter", "waltuh", "finger", "pinkman"]

@export var BlackFade: Node
var fadeTime = 0.75

# Called when the node enters the scene tree for the first time.
func _ready():
	
	BlackFade.FadeFromBlack()
	
	if(!MenuMusicPlayer.IsPlaying()):
		MenuMusicPlayer.Play()
	
	if OS.has_environment("USERNAME"):
		OSUsername = OS.get_environment("USERNAME")
		if(OSUsername.length() > 0):
			print(OSUsername)
			#print(OSUsername[0].to_upper())
			OSUsername[0] = OSUsername[0].to_upper()
			NameEntry.text = OSUsername
			NameEntry.caret_column = OSUsername.length()
	else:
		OSUsername = ""
		print("No default username")
	
	NameEntry.grab_focus()
	
	
	VideoPlayer.visible = false
	await get_tree().create_timer(0.2).timeout
	VideoPlayer.visible = true
	
	currVideoLength = 13.9
	idle = false
	VideoPlayer.stream = load("res://Video/MTT/delay/001Intro.ogv")
	VideoPlayer.loop = false
	VideoPlayer.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(!idle):
		if(VideoPlayer.stream_position > currVideoLength):
			idle = true
			#VideoPlayer.paused = true
			print("video done")
			#VideoPlayer.paused = false
			VideoPlayer.stream = load("res://Video/MTT/000Idle.ogv")
			#VideoPlayer.stream = load("res://Video/idle16Bit.ogv")
			VideoPlayer.loop = true
			VideoPlayer.play()
	pass

func startGame():
	disableInput = true
	var okName = true
	
	if(NameEntry.text.to_lower() != OSUsername.to_lower()):
		print("I guess you don't like your computer name")
	
	var i = 0
	while(i < badNames.size()):
		if(NameEntry.text.to_lower() == badNames[i]):
			okName = false
		i+=1
	
	if(NameEntry.text.to_lower() == "zucchini"):
		print("you must have been here before...")
		SFXZucchini.play()
		
		currVideoLength = 2.5
		idle = false
		VideoPlayer.stream = load("res://Video/MTT/004Before.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.5).timeout
	
	if(NameEntry.text.to_lower() == "beemovie"):
		SFXBee.play()
		
		currVideoLength = 2.5
		idle = false
		VideoPlayer.stream = load("res://Video/MTT/006Fav.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.5).timeout
	
	var nameIsFunny = false
	var j = 0
	while(j < funnyNames.size()):
		if(NameEntry.text.to_lower() == funnyNames[j]):
			nameIsFunny = true
		j+=1
	
	if(nameIsFunny):
		SFXWaltuh.play()
		currVideoLength = 2.2
		idle = false
		VideoPlayer.stream = load("res://Video/MTT/005Strange.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.2).timeout
		
	if(!okName):
		print("That't not your name!")
		SFXBuzz.play()
		WarningLabel.text = "That's not your name!"
		WarningLabel.visible = true
		
		if(NameEntry.text.to_lower() == "mario"):
			currVideoLength = 3.1
			idle = false
			VideoPlayer.stream = load("res://Video/MTT/002ThatsMy.ogv")
			VideoPlayer.loop = false
			VideoPlayer.play()
			await get_tree().create_timer(3.1).timeout
		else:
			currVideoLength = 6.1
			idle = false
			VideoPlayer.stream = load("res://Video/MTT/003IKnow.ogv")
			VideoPlayer.loop = false
			VideoPlayer.play()
			await get_tree().create_timer(2.9).timeout
		
		disableInput = false
		
	elif(NameEntry.text.length() > 0):
		print("START")
		
		WarningLabel.visible = false
		
		GlobalGameData.playerName = NameEntry.text
		GlobalGameData.hasSavedGame = true
		
		GlobalGameData.saveGame();
		
		currVideoLength = 2.6
		idle = false
		VideoPlayer.stream = load("res://Video/MTT/007Started.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.6).timeout
		
		BlackFade.FadeToBlack("res://Scenes/LevelSelect.tscn")
	else:
		print("NO NAME")
		SFXBuzz.play()
		WarningLabel.text = "Enter your name!"
		WarningLabel.visible = true
		disableInput = false


func _on_button_button_up():
	if(!disableInput):
		startGame()


func _on_name_entery_text_submitted(new_text):
	if(!disableInput):
		startGame()


func _on_button_back_button_up():
	#if(MenuMusicPlayer.IsPlaying()):
		#MenuMusicPlayer.Stop()
	BlackFade.FadeToBlack("res://Scenes/Title.tscn")
