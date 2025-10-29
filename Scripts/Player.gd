extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	idle()
	$AnimationPlayer.speed_scale = 0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func setSpeed(speed):
	var scaledSpeed = remap(speed, 0, 200, 0, 2)
	#print("scaledSpeed: " + str(scaledSpeed))
	$AnimationPlayer.speed_scale = scaledSpeed

func idle():
	$AnimationPlayer.play("idle")

func walk():
	$AnimationPlayer.play("walk")
	
	
func jump():
	$AnimationPlayer.play("jump")
