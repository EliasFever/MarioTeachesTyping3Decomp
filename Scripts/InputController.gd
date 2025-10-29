extends Node


@export var PauseMenu: Panel
@export var Player: Node2D
@export var GroundBricks: Node2D

@export var StandardBackground: Node2D
@export var EmailBackground: Node2D
@export var EvilBackground: Node2D
@export var Raz: Node2D

@export var UIHolderStandard: Control
@export var UIHolderEmail: Control

@export var SFXWinDing: AudioStreamPlayer2D
@export var SFXWinChimes: AudioStreamPlayer2D
@export var SFXBuzz: AudioStreamPlayer2D
@export var SFXFlashGood: AudioStreamPlayer2D
@export var SFXFlashBad: AudioStreamPlayer2D
@export var SFXFirework: AudioStreamPlayer2D


@export var MusSaxIntro: AudioStreamPlayer2D
@export var MusSax: AudioStreamPlayer2D
@export var MusSaxDrums: AudioStreamPlayer2D
@export var MusOutside: AudioStreamPlayer2D
@export var MusExpress: AudioStreamPlayer2D
@export var MusWater: AudioStreamPlayer2D
@export var MusClear: AudioStreamPlayer2D
@export var MusAmbient: AudioStreamPlayer2D
@export var MusClearSax: AudioStreamPlayer2D

@export var Level5Controller: Node

@export var BlackFade: Node

@export var FlagPole: Node

@export var GlitchStatic1: PackedScene
@export var GlitchStatic2: PackedScene

@export var VideoPlayer: VideoStreamPlayer

var flagPoleWidth = 30
var flagPoleTargetPosition = Vector2(0,233)

var UIHolder

var rng = RandomNumberGenerator.new()


var textFilePath = ""


var textToTypeString = ""
var textToTypeCurrWindow = ""
var overrideGoodText = ""

var textToTypeOriginalString = ""
var overrideGoodTextOriginal = ""

var typedTextString = ""
var typedTextCurrentWindow = ""

var textWindowSize = 75
var textStartOffsetString = ""
var textStartOffset = 20

var wpmInterval = 1
var currWpmIntervalTimer = 0
var charsTypedSinceLastWPMInterval = 0
var averageWpm = 0

var totalTime = 0
var totalCharsTyped = 0

var errors = 0

var paused = false

var levelComplete = false

var cursorBlinkTimeCurr = 0
var cursorBlinkTimeMax = 0.6
var cursorBlinkLastKeyPressTimer = 0.5

var timeSinceLastKeyPress = 0

var forceTypeGoodText = false
var forceTypeBadText = false
var disableBackSpace = false
var canType = false

var levelMusic = null

var glitchStaticSpawnTime = 1
var glitchStaticSpawnTimeMin = 1
var glitchStaticSpawnTimeMax = 4
var spawnGlitchStatic = false

var canHoldDownType = false

# Called when the node enters the scene tree for the first time.
func _ready():
	print("InputController _ready()")
	
	#TODO REMOVE
	#GlobalGameData.currentLevel = 2
	#forceTypeGoodText = true
	#forceTypeBadText = true
	
	GlobalGameData.prevLevelWPM = 0
	GlobalGameData.prevLevelTime = 0
	GlobalGameData.prevLevelError = 0
	
	BlackFade.FadeFromBlack()
	
	glitchStaticSpawnTime = glitchStaticSpawnTimeMax
	
	if(GlobalGameData.currentLevel == 4):
		UIHolder = UIHolderEmail
		UIHolderEmail.visible = true
		UIHolderStandard.visible = false
		Player.visible = false
		GroundBricks.visible = false
		StandardBackground.visible = false
		EmailBackground.visible = true
	else:
		UIHolder = UIHolderStandard
		UIHolderEmail.visible = false
		UIHolderStandard.visible = true
		Player.visible = true
		GroundBricks.visible = true
		StandardBackground.visible = true
		EmailBackground.visible = false
	
	
	textFilePath = "res://Text/level" + str(GlobalGameData.currentLevel) + ".txt"
	
	if(GlobalGameData.playerName.to_lower() == "beemovie" && GlobalGameData.currentLevel == 1):
		textFilePath = "res://Text/bee.txt"
	
	UIHolder.TypedTextLabel.text = ""
	#print(textFilePath)
	
	var i = 0
	while(i < textStartOffset):
		textStartOffsetString = textStartOffsetString + " "
		i+=1
	
	if(GlobalGameData.playerName == ""):
		GlobalGameData.playerName = "Player"
	
	UIHolder.PlayerNameLabel.text = GlobalGameData.playerName
	var file = FileAccess.open(textFilePath,FileAccess.READ)
	textToTypeString = textStartOffsetString + file.get_as_text()
	
	textToTypeString = textToTypeString.replace("PLAYERNAME", GlobalGameData.playerName)
	textToTypeOriginalString = textToTypeString
	
	if(GlobalGameData.currentLevel == 5):
		print("Start level 5")
		var level5GoodFile = FileAccess.open("res://Text/level5Good.txt",FileAccess.READ)
		StandardBackground.visible = false
		EmailBackground.visible = false
		EvilBackground.visible = true
		
		UIHolder.ErrorsLabel.visible = false
		UIHolder.WPMLabel.visible = false
		UIHolder.TimeLabel.visible = false
		UIHolder.TypedLabel.visible = false
		UIHolder.PlayerNameLabel.visible = false
		
		
		overrideGoodText = textStartOffsetString + level5GoodFile.get_as_text()
		overrideGoodTextOriginal = overrideGoodText
		Level5Controller.visible = true
		Level5Controller.process_mode = Node.PROCESS_MODE_INHERIT
		Level5Controller.StartLevel5()
	else:
		Level5Controller.TurnOff()
		Level5Controller.process_mode = Node.PROCESS_MODE_DISABLED
		Level5Controller.visible = false
	
	if(GlobalGameData.currentLevel == 4 || GlobalGameData.currentLevel == 5):
		FlagPole.visible = false
	else:
		FlagPole.position.x = flagPoleWidth * (textToTypeString.length())
		flagPoleTargetPosition.x = flagPoleWidth * (textToTypeString.length())
		flagPoleTargetPosition.x -= 423
		FlagPole.visible = true
	
	typedTextString = textStartOffsetString
	
	totalCharsTyped = textStartOffset
	
	updateTextToTypeLabel()
	updateTypedCharsLabel()
	
	await IntroVideo()
	
	if(GlobalGameData.currentLevel == 3):
		Raz.visible = true
		Raz.FadeIn()
	
	if(GlobalGameData.currentLevel == 1):
		levelMusic = MusOutside
		levelMusic.play()
		spawnGlitchStatic = false
	elif (GlobalGameData.currentLevel == 2):
		levelMusic = MusExpress
		levelMusic.play()
		spawnGlitchStatic = true
		glitchStaticSpawnTimeMin = 25
		glitchStaticSpawnTimeMax = 35
	elif (GlobalGameData.currentLevel == 3):
		levelMusic = MusWater
		levelMusic.play()
		spawnGlitchStatic = true
		glitchStaticSpawnTimeMin = 10
		glitchStaticSpawnTimeMax = 15
	elif (GlobalGameData.currentLevel == 4):
		levelMusic = null
		#levelMusic.play()
		spawnGlitchStatic = false
	elif (GlobalGameData.currentLevel == 5):
		levelMusic = MusSax
		#levelMusic.play()
		spawnGlitchStatic = true
		glitchStaticSpawnTimeMin = 1
		glitchStaticSpawnTimeMax = 4

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(!paused):
		if(!levelComplete && canType):
			calculateWPM(delta)
			totalTime += delta
			UIHolder.TimeLabel.text = "Time: " + str(int(totalTime))
			HandleStaticSpawn(delta)
			if(GlobalGameData.currentLevel == 3):
				SlowDownMusic(delta)
			
		blinkCursor(delta)
		timeSinceLastKeyPress += delta
		
		if(GlobalGameData.currentLevel != 4 && GlobalGameData.currentLevel != 5):
			MoveFlagPole(delta)

#func _unhandled_input(event):
func _input(event):
	#print(event.as_text())
	
	if(!levelComplete && canType):
		if (event is InputEventKey and event.is_pressed()):
			if(canHoldDownType || !event.echo):
				if(event.keycode == KEY_BACKSPACE):
					if(!paused):
						if(!disableBackSpace):
							handleBackSpace()
						else:
							SFXBuzz.play()
				else:
					if(!paused):
						handleOtherKeys(event)

func handleBackSpace():
	if(totalCharsTyped > textStartOffset):
		if(typedTextString[totalCharsTyped-1] != textToTypeString[totalCharsTyped-1]):
			if(!forceTypeGoodText && !forceTypeBadText):
				#print("It was an error")
				errors = errors - 1
				updateErrorsLabel()
		else:
			#print("It was not an error")
			pass
		
		typedTextString = typedTextString.erase(typedTextString.length()-1,1)
		
		totalCharsTyped = totalCharsTyped - 1
		
		flagPoleTargetPosition.x += flagPoleWidth
		
		updateTextToTypeLabel()
		updateTypedTextLabel()
		updateTypedCharsLabel()
		timeSinceLastKeyPress = 0
		

func handleOtherKeys(event):
	var typed_event = event as InputEventKey
	var key_typed = PackedByteArray([typed_event.unicode]).get_string_from_utf8()
	
	if(key_typed == ""):
		#print("NOT VALID")
		pass
	else:
		#print(key_typed)
		if(forceTypeGoodText):
			typedTextString = typedTextString + overrideGoodText[totalCharsTyped]
		elif(forceTypeBadText):
			typedTextString = typedTextString + textToTypeString[totalCharsTyped]
		else:
			typedTextString = typedTextString + key_typed
		
		if(textToTypeString[totalCharsTyped] == key_typed || forceTypeGoodText || forceTypeBadText):
			#print("correct!")
			pass
		else:
			#print("wrong!")
			errors = errors + 1
			updateErrorsLabel()
		
		charsTypedSinceLastWPMInterval = charsTypedSinceLastWPMInterval + 1
		
		totalCharsTyped = totalCharsTyped + 1
		
		flagPoleTargetPosition.x -= flagPoleWidth
		
		if(GlobalGameData.currentLevel == 5):
			if((totalCharsTyped >= textToTypeString.length()-textWindowSize+textStartOffset) || (totalCharsTyped >= overrideGoodText.length()-textWindowSize+textStartOffset)):
				print("CLOSE TO END")
				textToTypeString = textToTypeString + " " + textToTypeOriginalString.substr(textStartOffset, textToTypeOriginalString.length())
				overrideGoodText = overrideGoodText + " " + overrideGoodTextOriginal.substr(textStartOffset, overrideGoodTextOriginal.length())
				
				
		
		updateTextToTypeLabel()
		updateTypedTextLabel()
		updateTypedCharsLabel()
		timeSinceLastKeyPress = 0
		
		
		if(totalCharsTyped >= textToTypeString.length()):
			if(GlobalGameData.currentLevel != 5):
				levelFinished()

func levelFinished():
	print("DONE")
	
	levelComplete = true
	PauseMenu.canPause = false
	
	GlobalGameData.prevLevelWPM = int(averageWpm)
	GlobalGameData.prevLevelTime = int(totalTime)
	GlobalGameData.prevLevelError = int(errors)
	
	updatePlayer(0)
	
	if(GlobalGameData.currentLevel == 5):
		#if(levelMusic != null):
		#	levelMusic.FadeOut()
		pass
	else:
		if(levelMusic != null):
			levelMusic.stop()
	
	if(GlobalGameData.currentLevel == 4 || GlobalGameData.currentLevel == 5):
		pass
	else:
		if(GlobalGameData.currentLevel == 3):
			MusClear.pitch_scale = 0.3
		
		MusClear.play()
		await get_tree().create_timer(4.9).timeout
		
		if(GlobalGameData.currentLevel == 3):
			MusClear.stop()
		
		FlagPole.get_node("Fireworks").StartFireWorks()
		await get_tree().create_timer(1).timeout
	
	if(GlobalGameData.currentLevel == 4):
		if(errors > 0):
			UIHolder.ErrorsLabel.text = str(int(errors))
			UIHolder.ErrorsPopup.visible = true
			SFXWinDing.play()
			await get_tree().create_timer(4).timeout
		
		UIHolder.ErrorsPopup.visible = false
		UIHolder.EmailSentPopup.visible = true
		SFXWinChimes.play()
		await get_tree().create_timer(3.5).timeout
	
	
	if(GlobalGameData.numLevelsCleared < GlobalGameData.currentLevel):
		GlobalGameData.numLevelsCleared = GlobalGameData.currentLevel
	#GlobalGameData.levelsCleared[GlobalGameData.currentLevel] = true
	
	GlobalGameData.saveGame();
	#print("111")
	await get_tree().create_timer(1).timeout
	#print("222")
	
	if(GlobalGameData.currentLevel == 5):
		print("End level 5")
		BlackFade.FadeToBlack("res://Scenes/Credits.tscn")
	else:
		#BlackFade.FadeToBlack("res://Scenes/LevelSelect.tscn")
		BlackFade.FadeToBlack("res://Scenes/Results.tscn")
	

func calculateWPM(delta):
	currWpmIntervalTimer += delta
	if(currWpmIntervalTimer >= wpmInterval):
		currWpmIntervalTimer = 0
		#print(charsTypedSinceLastWPMInterval)
		
		var newWPM = (charsTypedSinceLastWPMInterval / 5.0) * 60.0
		averageWpm = (averageWpm + newWPM) / 2
		
		#print(int(averageWpm))
		
		charsTypedSinceLastWPMInterval = 0
		
		UIHolder.WPMLabel.text = "WPM: " + str(int(averageWpm))
		updatePlayer(averageWpm)
		
func updatePlayer(speed):
	if(speed >= 1):
		Player.walk()
		Player.setSpeed(speed)
		GroundBricks.setSpeed(speed)
	else:
		Player.idle()
		GroundBricks.setSpeed(0)

func updateTypedCharsLabel():
	var displayCharsTyped = 0
	
	displayCharsTyped = totalCharsTyped - textStartOffset
	
	UIHolder.TypedLabel.text = "Typed: " + str(int(displayCharsTyped)) + "/" + str(textToTypeString.length()-20)

func updateErrorsLabel():
	UIHolder.ErrorsLabel.text = "Errors: " + str(int(errors))
	
func updateTypedTextLabel():
	
	typedTextCurrentWindow = typedTextString.substr(totalCharsTyped - textStartOffset, textWindowSize)
	
	var formattedString = typedTextCurrentWindow
	
	var i = 0
	var numErrors = 0
	while(i < textStartOffset):
		var prefix = ""
		var suffix = ""
		var formatChar = false
		
		if(forceTypeGoodText):
			prefix = "[color=yellow]"
			suffix = "[/color]"
			formatChar = true
		elif(forceTypeBadText):
			prefix = "[color=hotpink]"
			suffix = "[/color]"
			formatChar = true
		elif(textToTypeCurrWindow[i] != typedTextCurrentWindow[i]):
			#Proper Error
			prefix = "[color=black][bgcolor=red]"
			suffix = "[/bgcolor][/color]"
			formatChar = true
		
		if(formatChar):
			var prefixSuffixLength = prefix.length() + suffix.length()
			#print(errorPrefixSuffixLength)
			
			var prefixOffset = prefix.length() + 1
			#print(errorPrefixOffset)
			
			formattedString = formattedString.insert(i + (numErrors*prefixSuffixLength), prefix)
			formattedString = formattedString.insert(i + (numErrors*prefixSuffixLength) + prefixOffset, suffix)
			
			numErrors += 1
			
			#print(formattedString)
		
		i += 1
	
	UIHolder.TypedTextLabel.text = formattedString

func updateTextToTypeLabel():
	textToTypeCurrWindow = textToTypeString.substr(totalCharsTyped - textStartOffset, textWindowSize)
	#print(textToTypeCurrWindow)
	UIHolder.TextToTypeLabel.text = textToTypeCurrWindow

func blinkCursor(delta):
	if(UIHolder.Cursor != null && !levelComplete && !paused && canType):
		cursorBlinkTimeCurr += delta
		if(timeSinceLastKeyPress < cursorBlinkLastKeyPressTimer):
			UIHolder.Cursor.visible = true
		else:
			if(cursorBlinkTimeCurr >= cursorBlinkTimeMax):
				UIHolder.Cursor.visible = !UIHolder.Cursor.visible
				cursorBlinkTimeCurr = 0

func StartPositivity():
	print("Let's get positive!")
	SFXFlashGood.play()
	forceTypeGoodText = true
	forceTypeBadText = false
	disableBackSpace = true
	
	var blankStr = ""
	var i = 0
	while(i < totalCharsTyped):
		blankStr = blankStr + " "
		i+=1
	print(blankStr)
	typedTextString = blankStr
	
	updateTypedTextLabel()
	
func StartNegativity():
	print("Let's get negative!")
	SFXFlashBad.play()
	forceTypeGoodText = false
	forceTypeBadText = true
	disableBackSpace = true

	typedTextString = textToTypeString.substr(0,totalCharsTyped)
	
	updateTypedTextLabel()

func MoveFlagPole(delta):
	#FlagPole.position = flagPoleTargetPosition
	#FlagPole.position = FlagPole.position.lerp(flagPoleTargetPosition, delta)
	#print(FlagPole.position.distance_to(flagPoleTargetPosition))
	var flagPoleDiff = FlagPole.position - flagPoleTargetPosition
	#print(diff.normalized())
	#
	#var flagSpeed = averageWpm
	#if(flagSpeed <= 0):
		#flagSpeed = 1
	#
	#if(flagSpeed > 30):
		#flagSpeed = 30
	
	var flagSpeed = 5
	
	if(totalCharsTyped <= textToTypeString.length() - textWindowSize):
		flagSpeed = 30
	else:
		#print("NOT 30")
		pass
	
	FlagPole.position -= flagPoleDiff * delta * flagSpeed

func HandleStaticSpawn(delta):
	if(spawnGlitchStatic):
		glitchStaticSpawnTime -= delta
		#print(glitchStaticSpawnTime)
		if(glitchStaticSpawnTime <= 0):
			SpawnStatic()
			glitchStaticSpawnTime = rng.randi_range(glitchStaticSpawnTimeMin,glitchStaticSpawnTimeMax)

func SpawnStatic():
	
	var glitchStatic = null
	
	#var ran = rng.randi_range(0,1)
	#if(ran == 0):
	#	glitchStatic = GlitchStatic1.instantiate()
	#elif(ran == 1):
	#	glitchStatic = GlitchStatic2.instantiate()
	
	glitchStatic = GlitchStatic2.instantiate()
	
	glitchStatic.position.x += rng.randi_range(0,640)
	glitchStatic.position.y += rng.randi_range(0,480)
	
	self.add_child(glitchStatic)

func IntroVideo():
	print("IntroVideo")
	
	UIHolder.TypedTextLabel.visible = false
	UIHolder.TextToTypeLabel.visible = false
	UIHolder.Cursor.visible = false
	
	var switchToIdle = false
	
	VideoPlayer.stream = load("res://Video/MTT/019GetReady.ogv")
	
	var waitTime = 2.1
	
	if(GlobalGameData.currentLevel == 1):
		VideoPlayer.stream = load("res://Video/MTT/019GetReady.ogv")
		waitTime = 2.1
	elif(GlobalGameData.currentLevel == 2):
		VideoPlayer.stream = load("res://Video/MTT/022NiceStory.ogv")
		waitTime = 3.52
	elif(GlobalGameData.currentLevel == 3):
		VideoPlayer.stream = load("res://Video/MTT/025InThis.ogv")
		waitTime = 5.2
	elif(GlobalGameData.currentLevel == 4):
		VideoPlayer.stream = load("res://Video/MTT/028IWantYou.ogv")
		waitTime = 3.6
	elif(GlobalGameData.currentLevel == 5):
		VideoPlayer.stream = load("res://Video/MTT/031FinalLesson.ogv")
		waitTime = 5.1
		switchToIdle = true
	
	VideoPlayer.loop = false
	VideoPlayer.play()
	
	#TODO await intro
	#await get_tree().create_timer(0.5).timeout
	await get_tree().create_timer(waitTime).timeout
	
	if(switchToIdle):
		VideoPlayer.stream = load("res://Video/MTT/000Idle.ogv")
		VideoPlayer.loop = true
		VideoPlayer.play()
	else:		
		VideoPlayer.visible = false
	
	UIHolder.TypedTextLabel.visible = true
	UIHolder.TextToTypeLabel.visible = true
	UIHolder.Cursor.visible = true
	
	canType = true

func SlowDownMusic(delta):
	#print(levelMusic.pitch_scale)
	if(levelMusic.pitch_scale > 0.4):
		levelMusic.pitch_scale -= (delta * 0.01)
		pass
