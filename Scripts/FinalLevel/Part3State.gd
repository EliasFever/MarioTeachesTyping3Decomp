extends FinalLevelState

class_name Part3State

var timeInState = 0

var charsTypedWhenEnterState = 0

var lastCheckedChars = 0
var shakeAmmount = 0

var marioDead = false
var canHurtMario = false

var normalHurtVolume = -15
var fadeInHurtVolume = -50

var finalStretch = false

var rng = RandomNumberGenerator.new()

signal charHasBeenTyped(totalTyped)

var sequencePart = 0
var partStarted = false
var timeInPart = 0
var charsTypedAtStartOfPart = 0

var displayHappyEffects

func enter():
	print("Enter Part3State")
		
	#Do it here again for debuging
	FinalLevelController.InputController.MusAmbient.stop()
	FinalLevelController.InputController.spawnGlitchStatic = false
	
	FinalLevelController.BillyCSpeechBubble.mute = true
	FinalLevelController.BillyCSpeechBubble.bounceToLetters = false
	
	
	charsTypedWhenEnterState = FinalLevelController.InputController.totalCharsTyped
	
	lastCheckedChars = FinalLevelController.InputController.totalCharsTyped
	
	#for debug TODO REMOVE?
	await get_tree().create_timer(0.1).timeout
	FinalLevelController.BillyC.visible = true
	FinalLevelController.BillyC.currScale = 1
	
	FinalLevelController.InputController.MusSaxIntro.play()
	await Signal(FinalLevelController.InputController.MusSaxIntro, 'finished')
	FinalLevelController.BillyCSpeechBubble.BillyC.freqOverRide = 14
	FinalLevelController.InputController.MusSax.play()
	
	#var a = await charHasBeenTyped
	#print("YAHOOOO" + str(a))

	FinalLevelController.BillyCSpeechBubble.DisplayMessage("Ok ready!\nJust start [color=red]typing\nanything[/color] and I'll\nconvert it to\npositive words!");
	FinalLevelController.StartPositivity()
	lastCheckedChars = FinalLevelController.InputController.totalCharsTyped
	canHurtMario = true
	
func exit():
	pass

func update(delta):
	timeInState += delta
	
	if(FinalLevelController.InputController.totalCharsTyped > lastCheckedChars):
		HandleHurtMario(delta)
		charHasBeenTyped.emit(FinalLevelController.InputController.totalCharsTyped)
	
	timeInPart += delta
	#print(charsTypedAtStartOfPart)
	match sequencePart:
		0:
			Part0()
		1:
			Part1()
		2:
			Part2()
		3:
			Part3()
		4:
			Part4()
		5:
			Part5()
		6:
			Part6()
		7:
			Part7()
		8:
			Part8()
		9:
			Part9()
		10:
			Part10()

func Part0():
	if(!partStarted):
		print("Start Part0")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
	else:
		if(timeInPart >= 8 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 25):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part1():
	if(!partStarted):
		print("Start Part1")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("");
		#print("BEFORE AAA")
		#DisplayMarioMessage("Whats going on? Stop that", 3)
		FinalLevelController.VideoPlayer.volume_db = 0
		FinalLevelController.PlayVideo("res://Video/MTT/037WhatsGoing.ogv", 8)
		FinalLevelController.lookDownIdle = true
		#print("AFTER AAA")
	else:
		if(timeInPart >= 4 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 100):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part2():
	if(!partStarted):
		print("Start Part2")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("It's working!");
	else:
		if(timeInPart >= 3 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 110):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part3():
	if(!partStarted):
		print("Start Part3")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("Faster!\nReally mash that\nkeyboard!");
		#DisplayMarioMessage("AHH!", 3)
		FinalLevelController.PlayVideo("res://Video/MTT/038Stop.ogv", 3)
	else:
		if(timeInPart >= 3 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 150):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part4():
	if(!partStarted):
		print("Start Part4")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("Keep typing\nPLAYERNAME!\n[rainbow]You can do it![/rainbow]".replace("PLAYERNAME", GlobalGameData.playerName));
		DisplayMarioMessage("", 3)
		displayHappyEffects = true
	else:
		if(timeInPart >= 3 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 175):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part5():
	if(!partStarted):
		print("Start Part5")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.StartFire()
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("");
		#DisplayMarioMessage("IT BURNS!", 3)
		FinalLevelController.VideoPlayer.volume_db = -1
		FinalLevelController.PlayVideo("res://Video/MTT/039ItBurns.ogv", 4.2)
		FinalLevelController.lookDownIdle = false
		FinalLevelController.hurtIdle = true
		displayHappyEffects = true
	else:
		if(timeInPart >= 5 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 150):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part6():
	if(!partStarted):
		print("Start Part6")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("")
		#DisplayMarioMessage("AHHH!", 3)
		FinalLevelController.PlayVideo("res://Video/MTT/041MyPower.ogv", 3.2)
		finalStretch = true
	else:
		if(timeInPart >= 4.5 && FinalLevelController.InputController.totalCharsTyped > charsTypedAtStartOfPart + 80):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part7():
	if(!partStarted):
		print("Start Part7")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.InputController.canType = false
		FinalLevelController.InputController.averageWpm = 10
		FinalLevelController.InputController.updatePlayer(10)
		FinalLevelController.SFXMarioHurtFinal.play()
		FinalLevelController.StopFire()
		marioDead = true
		FinalLevelController.VideoPlayer.volume_db = -3
		FinalLevelController.PlayVideo("res://Video/MTT/042Explode.ogv", 99)
		FinalLevelController.InputController.MusSax.stop()
		FinalLevelController.InputController.MusClearSax.play()
	else:
		if(timeInPart >= 8):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part8():
	if(!partStarted):
		print("Start Part8")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		
		FinalLevelController.MarioHead.visible = false
		FinalLevelController.MarioSpeechBubbleLabel.text = ""
		
		FinalLevelController.BillyCSpeechBubble.mute = false
		FinalLevelController.BillyCSpeechBubble.BillyC.freqOverRide = 10
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("You did it!\nGreat job!\nYour country is \nproud of you!");
		FinalLevelController.InputController.averageWpm = 0
		FinalLevelController.InputController.updatePlayer(0)
	else:
		if(timeInPart >= 5):
			sequencePart += 1
			timeInPart = 0
			partStarted = false
func Part9():
	if(!partStarted):
		print("Start Part9")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("Catch you on\nthe flipside!");
		#FinalLevelController.InputController.levelMusic.FadeOut()
	else:
		if(timeInPart >= 4):
			sequencePart += 1
			timeInPart = 0
			partStarted = false

func Part10():
	if(!partStarted):
		print("Start Part10")
		charsTypedAtStartOfPart = FinalLevelController.InputController.totalCharsTyped
		partStarted = true
		FinalLevelController.BillyCSpeechBubble.last = true
		FinalLevelController.BillyCSpeechBubble.DisplayMessage("");
		FinalLevelController.SFXSlideDown.play()
		FinalLevelController.BillyC.Shrink()
		#FinalLevelController.InputController.levelMusic.FadeOut()
	else:
		if(timeInPart >= 1):
			sequencePart += 1
			timeInPart = 0
			partStarted = false
			FinalLevelController.InputController.levelFinished()

func HandleHurtMario(delta):
	if(!marioDead && canHurtMario):			
		#print(FinalLevelController.InputController.totalCharsTyped-20)
		#print("hurt mario " + str(FinalLevelController.InputController.totalCharsTyped) + "|" + str(charsTypedWhenEnterState))
		lastCheckedChars = FinalLevelController.InputController.totalCharsTyped
		#print(shakeAmmount)
		FinalLevelController.MarioHead.maxShakeStrength = shakeAmmount
		FinalLevelController.MarioHead.StartShake()
		
		if(sequencePart >= 6):
			FinalLevelController.SFXMarioHurt.volume_db = normalHurtVolume
			FinalLevelController.SFXMarioHurt3.play()
			FinalLevelController.SFXMarioHurt2.play()
			FinalLevelController.SFXMarioHurt.play()
			SpawnStar(1)
			shakeAmmount += 0.1
		elif(sequencePart > 5):
			FinalLevelController.SFXMarioHurt.volume_db = normalHurtVolume
			FinalLevelController.SFXMarioHurt2.play()
			FinalLevelController.SFXMarioHurt.play()
			SpawnStar(1)
			shakeAmmount += 0.1
		elif(sequencePart > 2):
			FinalLevelController.SFXMarioHurt.volume_db = normalHurtVolume
			FinalLevelController.SFXMarioHurt.play()
			SpawnStar(1)
			shakeAmmount += 0.1
		else:
			var a = shakeAmmount
			if(a > 1):
				a = 1
			SpawnStar(a)
			FinalLevelController.SFXMarioHurt.volume_db = fadeInHurtVolume
			FinalLevelController.SFXMarioHurt.play()
			fadeInHurtVolume += 0.3
			#print(fadeInHurtVolume)
			if(fadeInHurtVolume > normalHurtVolume):
				fadeInHurtVolume = normalHurtVolume
			shakeAmmount += 0.01
		
		
		if(shakeAmmount > 150):
			shakeAmmount = 150
			
		if(displayHappyEffects):
			FinalLevelController.HappyEffects.alpha += 0.01
		
		if(FinalLevelController.HappyEffects.alpha > 1):
			FinalLevelController.HappyEffects.alpha = 1
		
		#print(FinalLevelController.HappyEffects.alpha)

func physics_update(delta):
	pass

func SpawnStar(alpha):
	var star = FinalLevelController.StarEffect.instantiate()
	star.position = FinalLevelController.MarioHead.position
	
	star.position.x += (FinalLevelController.MarioHead.size.x)/2
	star.position.y += (FinalLevelController.MarioHead.size.y)/2
	
	star.position.x += rng.randi_range(-50,50)
	star.position.y += rng.randi_range(-50,50)
	
	var color = star.modulate
	color.a = alpha
	
	star.modulate = color
	
	FinalLevelController.MarioHead.add_child(star)

func DisplayMarioMessage(message, waitTime):
	FinalLevelController.MarioSpeechBubbleLabel.text = message
	#print("before delay")
	await get_tree().create_timer(waitTime).timeout
	#print("after delay")
	FinalLevelController.MarioSpeechBubbleLabel.text = ""
