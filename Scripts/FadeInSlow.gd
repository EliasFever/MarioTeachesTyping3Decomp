extends Sprite2D

var speed = 0.0006


var alpha = 0
var maxAlpha = 0.03

var begin = false

# Called when the node enters the scene tree for the first time.
func _ready():
	self.modulate.a = alpha
	#FadeIn()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(begin):
		if(alpha >= maxAlpha):
			alpha = maxAlpha
			#print("done")
		else:
			alpha += speed * delta
			self.modulate.a = alpha
			#print(alpha)

func FadeIn():
	alpha = 0
	begin = true

