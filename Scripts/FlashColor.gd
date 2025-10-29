extends ColorRect

var currAlpha = 0

var up = false
var down = false

var flashSpeed = 6

var beforeBG = null
var afterBG = null

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	HandleFlash(delta)

func HandleFlash(delta):
	if(up):
		currAlpha += (delta * flashSpeed)
		if(currAlpha >= 1):
			currAlpha = 1
			up = false
			down = true
			if(beforeBG):
				beforeBG.visible = false
			if(afterBG):
				afterBG.visible = true
	elif(down):
		currAlpha -= (delta * flashSpeed)
		if(currAlpha <= 0):
			currAlpha = 0
			self.visible = false
			down = false
	
	self.color.a = currAlpha

func Flash():
	self.color.a = currAlpha
	self.visible = true
	up = true
	down = false
	
