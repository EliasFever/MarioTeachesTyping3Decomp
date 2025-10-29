extends Node

var timeInPart = 0
var part = 0


# Called when the node enters the scene tree for the first time.
func _ready():
	$CanvasLayer/BlackFade.FadeFromBlack()
	$CanvasLayer/Warning.FadeIn()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	timeInPart += delta
	
	if(part == 0):
		if(timeInPart > 3):
			$CanvasLayer/Warning.FadeOut()
			part+=1
			timeInPart = 0
	elif(part == 1):
		if(timeInPart > 1):
			$CanvasLayer/Logo.FadeIn()
			$Jingle.play()
			part+=1
			timeInPart = 0
	elif(part == 2):
		if(timeInPart > 2):
			$CanvasLayer/BlackFade.FadeToBlack("res://Scenes/Title.tscn")
			part+=1
			timeInPart = 0
