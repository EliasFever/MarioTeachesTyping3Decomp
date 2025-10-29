extends Node2D

var begin = false

var fireTwo = false
var fireThree = false

var animTime = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(begin):
		animTime += delta
		if(animTime > 0.3 && !fireTwo):
			$particles2.emitting = true
			$SFXFirework.play()
			fireTwo = true
		if(animTime > 0.6 && !fireThree):
			$particles3.emitting = true
			$SFXFirework.play()
			fireThree = true

func StartFireWorks():
	begin = true
	$particles1.emitting = true
	$SFXFirework.play()
