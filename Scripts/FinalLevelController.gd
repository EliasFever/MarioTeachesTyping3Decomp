extends Control

@export var InputController: Node

@export var BillyC: Node
@export var BillyCSpeechBubble: Node
@export var PopupAd: Node

@export var MarioHead: Node
@export var MarioSpeechBubbleLabel: RichTextLabel
@export var VideoPlayer: VideoStreamPlayer

var idle = false
var currVideoLength = 99
var hurtIdle = false
var lookDownIdle = false

@export var SFXWinDing: AudioStreamPlayer2D
@export var SFXWinChimes: AudioStreamPlayer2D

@export var SFXSlideUp: AudioStreamPlayer2D
@export var SFXSlideDown: AudioStreamPlayer2D

@export var SFXMarioHurt: AudioStreamPlayer2D
@export var SFXMarioHurt2: AudioStreamPlayer2D
@export var SFXMarioHurt3: AudioStreamPlayer2D
@export var SFXMarioHurt4: AudioStreamPlayer2D
@export var SFXMarioHurtFinal: AudioStreamPlayer2D

@export var SFXFireStart: AudioStreamPlayer2D
@export var SFXFireLoop: AudioStreamPlayer2D

@export var HappyEffects: Node2D

@export var StarEffect: PackedScene

@export var BlackFade: Node

@export var Fire: Node

@export var TryTypingLabel: Node

var ThisThingIsActive = false


# Called when the node enters the scene tree for the first time.
func _ready():
	print("FinalLevelController _ready()")
	PopupAd.visible = false
	BillyCSpeechBubble.visible = false
	BillyC.visible = false
	HappyEffects.visible = true
	TryTypingLabel.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(!idle):
		if(VideoPlayer.stream_position > currVideoLength):
			idle = true
			print("video done")
			
			if(hurtIdle):
				VideoPlayer.stream = load("res://Video/MTT/040HurtLoop.ogv")
			elif(lookDownIdle):
				VideoPlayer.stream = load("res://Video/MTT/043LookIdle.ogv")
			else:
				VideoPlayer.stream = load("res://Video/MTT/000Idle.ogv")
			
			VideoPlayer.loop = true
			VideoPlayer.play()
	
func TurnOff():
	print("FinalLevelController TurnOff()")
	$FinalLevelStateMachine.ThisThingIsActive = false

func StartLevel5():
	print("StartLevel5")
	self.visible = true
	$FinalLevelStateMachine.ThisThingIsActive = true
	InputController.MusAmbient.play()
	InputController.MusAmbient.FadeIn()

func ShowPopup():
	await get_tree().create_timer(1).timeout
	
	PopupAd.visible = true
	PopupAd.Grow()
		
	SFXSlideUp.play()
	await get_tree().create_timer(0.2).timeout
	SFXWinDing.play()

	

func StartNegativity():
	InputController.StartNegativity()
	
	$FlashNegative.Flash()

func StartPositivity():
	InputController.StartPositivity()
	
	$FlashPositive.beforeBG = InputController.EvilBackground
	$FlashPositive.afterBG = InputController.StandardBackground
	$FlashPositive.Flash()
	
	
func StartFire():
	Fire.emitting = true
	SFXFireStart.play()
	SFXFireLoop.play()
	
func StopFire():
	Fire.emitting = false
	SFXFireLoop.stop()

func PlayVideo(path, len):
	VideoPlayer.stream = load(path)
	VideoPlayer.loop = false
	VideoPlayer.play()
	currVideoLength = len
	idle = false
