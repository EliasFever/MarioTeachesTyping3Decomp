extends Node2D

var speed = 0

var i = 0


var spriteWidth = 480

# Called when the node enters the scene tree for the first time.
func _ready():
	$BrickSprite.position.x = 0
	$BrickSprite2.position.x = spriteWidth * 2
	$BrickSprite3.position.x = spriteWidth * 4


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
#	for brick in get_children():
#		brick.position.x = brick.position.x - speed * delta
#		if(brick.position.x <= -360):
#			brick.position.x = 100
	
	#$BrickSprite.position.x = $BrickSprite.position.x - speed * delta
	#if($BrickSprite.position.x <= -spriteWidth):
		#$BrickSprite.position.x = $BrickSprite3.position.x + spriteWidth*2
	#
	#$BrickSprite2.position.x = $BrickSprite2.position.x - speed * delta
	#if($BrickSprite2.position.x <= -spriteWidth):
		#$BrickSprite2.position.x = $BrickSprite.position.x + spriteWidth*2
		#
	#$BrickSprite3.position.x = $BrickSprite3.position.x - speed * delta
	#if($BrickSprite3.position.x <= -spriteWidth):
		#$BrickSprite3.position.x = $BrickSprite2.position.x + spriteWidth*2
	
	
	$BrickSprite4.region_rect = Rect2(i,0,480,16)
	
	i = i + delta * speed


func setSpeed(newSpeed):
	var scaledSpeed = remap(newSpeed, 0, 200, 0, 300)
	speed = scaledSpeed
