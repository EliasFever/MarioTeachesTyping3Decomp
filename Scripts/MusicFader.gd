extends AudioStreamPlayer2D

@export var fadeSpeed:float

var direction = 0
var doneFading = true

var volume = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	volume = self.volume_db
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(doneFading):
		pass
	else:
		#print(volume)
		if(direction == -1):
			#print(volume)
			volume -= fadeSpeed
			self.volume_db = volume
			if(volume <= -80):
				volume = -80
				doneFading = true
		elif(direction == 1):
			volume += fadeSpeed
			self.volume_db = volume
			if(volume >= 0):
				volume = 0
				doneFading = true


func FadeIn():
	print("FadeIn()")
	self.volume_db = -80
	direction = 1
	doneFading = false
	
func FadeOut():
	print("FadeOut()")
	direction = -1
	doneFading = false
