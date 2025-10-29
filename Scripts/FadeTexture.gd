extends TextureRect

var speed = 0.05

#Have to change scene like this due to Godot bug
var sceneChangeWaitTime = 0.4

var direction = 0
var doneFading = true

var alpha = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate.a = alpha
	#self.color.a = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(doneFading):
		pass
	else:
		if(direction == -1):
			alpha -= speed
			self.modulate.a = alpha
			if(alpha <= 0):
				alpha = 0
				doneFading = true
		elif(direction == 1):
			alpha += speed
			self.modulate.a = alpha
			if(alpha >= 1):
				alpha = 1
				doneFading = true

func FadeOut():
	#print("FadeFromBlack()")
	direction = -1
	doneFading = false
	
func FadeIn():
	#print("FadeToBlack()")
	direction = 1
	doneFading = false
