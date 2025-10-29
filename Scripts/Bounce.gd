extends Node

var originalPos:Vector2 = Vector2.ZERO

var time:float = 0.0

@export var freq = 20 
@export var mag = 10

# Called when the node enters the scene tree for the first time.
func _ready():
	originalPos = self.position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	time+=delta
	self.position.y = originalPos.y + sin(time *freq) * mag
	pass
