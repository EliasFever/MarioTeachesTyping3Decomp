extends TextureRect

var currScale = 0

var grow = false
var shrink = false

var growShrinkSpeed = 6

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	HandleGrowShrink(delta)

func HandleGrowShrink(delta):
	if(grow):
		currScale += (delta * growShrinkSpeed)
		if(currScale >= 1):
			currScale = 1
			grow = false
	elif(shrink):
		currScale -= (delta * growShrinkSpeed)
		if(currScale <= 0):
			currScale = 0
			self.visible = false
			shrink = false
	
	self.scale.x = currScale
	self.scale.y = currScale

func Grow():
	self.scale.x = 0
	self.scale.y = 0
	grow = true
	shrink = false
	
func Shrink():
	self.scale.x = 1
	self.scale.y = 1
	grow = false
	shrink = true
