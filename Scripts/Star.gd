extends Node2D

var animTime = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	$Sprite2D/AnimationPlayer.play("explode")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$Star.modulate.a -= 0.1
	if($Star.modulate.a <= 0):
		queue_free()
	
	#animTime += delta
	#if(animTime >= 0.4):
		#queue_free()
