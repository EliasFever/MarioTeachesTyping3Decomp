extends Node

@export var PlayerNameLabel: Label

@export var levelButtons: Array[Button] = []

@export var VideoPlayer: VideoStreamPlayer

@export var BlackFade: Node
var fadeTime = 0.75

var idle = false
var disableInput = false
var currVideoLength = 99

var pickALessonTimeMax = 20
var pickALessonTimeCurr = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	
	#TODO Debug
	#GlobalGameData.numLevelsCleared = 5
	
	if(GlobalGameData.playerName.to_lower() == "zucchini"):
		var myColor = Color(0.0,1.0,0.0,1.0)
		PlayerNameLabel.set("theme_override_colors/font_color",myColor)
	
	
	BlackFade.FadeFromBlack()
	
	if(!MenuMusicPlayer.IsPlaying()):
		MenuMusicPlayer.Play()
		
	PlayerNameLabel.text = "Welcome " + GlobalGameData.playerName
	SetUpLevels()
	
	#VideoPlayer.visible = false
	#await get_tree().create_timer(0.5).timeout
	#VideoPlayer.visible = true
	
	currVideoLength = 4.9
	VideoPlayer.stream = load("res://Video/MTT/008LessonSel.ogv")
	
	if(GlobalGameData.numLevelsCleared == 0):
		currVideoLength = 4.9
		VideoPlayer.stream = load("res://Video/MTT/045LessonSelect.ogv")
	elif(GlobalGameData.numLevelsCleared == 1):
		currVideoLength = 5
		VideoPlayer.stream = load("res://Video/MTT/046Copyright.ogv")
	elif(GlobalGameData.numLevelsCleared == 2):
		currVideoLength = 3.6
		VideoPlayer.stream = load("res://Video/MTT/015Veg.ogv")
	elif(GlobalGameData.numLevelsCleared == 3):
		currVideoLength = 2.6
		VideoPlayer.stream = load("res://Video/MTT/014Hell.ogv")
	elif(GlobalGameData.numLevelsCleared == 4):
		currVideoLength = 9.1
		VideoPlayer.stream = load("res://Video/MTT/017Joke.ogv")
	elif(GlobalGameData.numLevelsCleared == 5):
		currVideoLength = 3
		VideoPlayer.stream = load("res://Video/MTT/010GoodAt.ogv")
	
	VideoPlayer.loop = false
	VideoPlayer.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#if(!VideoPlayer.is_playing()):
	if(!idle):
		if(VideoPlayer.stream_position > currVideoLength):
			idle = true
			#VideoPlayer.paused = true
			print("video done")
			#VideoPlayer.paused = false
			VideoPlayer.stream = load("res://Video/MTT/000Idle.ogv")
			VideoPlayer.loop = true
			VideoPlayer.play()
	
	if(!disableInput):
		pickALessonTimeCurr += delta
		if(pickALessonTimeCurr >= pickALessonTimeMax):
			pickALessonTimeCurr = 0
			pickALessonTimeMax += 10
			
			currVideoLength = 4.2
			VideoPlayer.stream = load("res://Video/MTT/009Pick.ogv")
			VideoPlayer.loop = false
			VideoPlayer.play()
			idle = false

func SetUpLevels():
	
	#GlobalGameData.numLevelsCleared = 5
	
	var i = GlobalGameData.numLevels - 1
	while(i > GlobalGameData.numLevelsCleared):
		#print(i)

		levelButtons[i].disabled = true
		levelButtons[i].get_node("Label").set("theme_override_colors/font_color", Color(0.5, 0.5, 0.5))
		levelButtons[i].get_node("DisableOverlay").visible = true
		#levelButtons[i].visible = false
		i-=1
		
	var j = 0
	while(j < GlobalGameData.numLevelsCleared):
		levelButtons[j].get_node("Checkmark").visible = true
		j+=1

func _on_button_level_1_button_up():
	if(!disableInput):
		disableInput = true
		
		currVideoLength = 99
		VideoPlayer.stream = load("res://Video/MTT/018Lesson1.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.5).timeout
		
		GlobalGameData.currentLevel = 1
		VideoPlayer.paused = true
		if(MenuMusicPlayer.IsPlaying()):
			MenuMusicPlayer.Stop()
		BlackFade.FadeToBlack("res://Scenes/MainGame.tscn")

func _on_button_level_2_button_up():
	if(!disableInput):
		disableInput = true
		
		currVideoLength = 99
		VideoPlayer.stream = load("res://Video/MTT/021Lesson2.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.5).timeout
		
		GlobalGameData.currentLevel = 2
		VideoPlayer.paused = true
		if(MenuMusicPlayer.IsPlaying()):
			MenuMusicPlayer.Stop()
		BlackFade.FadeToBlack("res://Scenes/MainGame.tscn")

func _on_button_level_3_button_up():
	if(!disableInput):
		disableInput = true
		
		currVideoLength = 99
		VideoPlayer.stream = load("res://Video/MTT/024Lesson3.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(2.5).timeout
		
		GlobalGameData.currentLevel = 3
		VideoPlayer.paused = true
		if(MenuMusicPlayer.IsPlaying()):
			MenuMusicPlayer.Stop()
		BlackFade.FadeToBlack("res://Scenes/MainGame.tscn")


func _on_button_level_4_button_up():
	if(!disableInput):
		disableInput = true
		
		currVideoLength = 99
		VideoPlayer.stream = load("res://Video/MTT/027Lesson4.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(4.21).timeout
		
		GlobalGameData.currentLevel = 4
		VideoPlayer.paused = true
		if(MenuMusicPlayer.IsPlaying()):
			MenuMusicPlayer.Stop()
		BlackFade.FadeToBlack("res://Scenes/MainGame.tscn")


func _on_button_level_5_button_up():
	if(!disableInput):
		disableInput = true
		
		currVideoLength = 99
		VideoPlayer.stream = load("res://Video/MTT/030Lesson5.ogv")
		VideoPlayer.loop = false
		VideoPlayer.play()
		await get_tree().create_timer(3.8).timeout
		
		GlobalGameData.currentLevel = 5
		VideoPlayer.paused = true
		if(MenuMusicPlayer.IsPlaying()):
			MenuMusicPlayer.Stop()
		BlackFade.FadeToBlack("res://Scenes/MainGame.tscn")


func _on_button_back_button_up():
	if(!disableInput):
		disableInput = true
		VideoPlayer.paused = true
		BlackFade.FadeToBlack("res://Scenes/Title.tscn")
