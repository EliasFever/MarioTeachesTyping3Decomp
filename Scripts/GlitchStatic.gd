extends Node

var rng = RandomNumberGenerator.new()

var timeLife = 2

# Called when the node enters the scene tree for the first time.
func _ready():
	timeLife = rng.randf_range(0.1,0.6)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	timeLife -= delta
	if(timeLife <= 0):
		queue_free()
