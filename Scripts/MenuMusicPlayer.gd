extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func Play():
	$AudioStreamPlayer2D.play()
	
func Stop():
	$AudioStreamPlayer2D.stop()

func IsPlaying():
	return $AudioStreamPlayer2D.playing

func FadeOut():
	$AudioStreamPlayer2D.FadeOut()
