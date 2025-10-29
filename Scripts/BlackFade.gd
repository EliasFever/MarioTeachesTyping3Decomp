extends ColorRect

var speed = 0.05

#Have to change scene like this due to Godot bug
var sceneToChangeTo = ""
var sceneChangeWaitTime = 0.4

var direction = 0
var doneFading = true

var alpha = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	self.color.a = alpha
	#self.color.a = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(doneFading):
		if(sceneToChangeTo != ""):
			sceneChangeWaitTime -= delta
			if(sceneChangeWaitTime <= 0):
				get_tree().change_scene_to_file(sceneToChangeTo)
	else:
		if(direction == -1):
			alpha -= speed
			self.color.a = alpha
			if(alpha <= 0):
				alpha = 0
				doneFading = true
		elif(direction == 1):
			alpha += speed
			self.color.a = alpha
			if(alpha >= 1):
				alpha = 1
				doneFading = true

func FadeFromBlack():
	print("FadeFromBlack()")
	direction = -1
	doneFading = false
	
func FadeToBlack(nextScene):
	print("FadeToBlack()")
	sceneToChangeTo = nextScene
	direction = 1
	doneFading = false
