extends Node

var maxShakeStrength = 30.0
var shakeFade = 10.0

var rng = RandomNumberGenerator.new()

var currShakeStrength: float = 0.0

var originalPos = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready():
	originalPos = self.position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(currShakeStrength > 0.001):
		currShakeStrength = lerpf(currShakeStrength, 0, shakeFade * delta)
		self.position = originalPos + randomOffset()
	else:
		self.position = originalPos

func StartShake():
	#print("StartShake")
	currShakeStrength = maxShakeStrength

func randomOffset() -> Vector2:
	return Vector2(rng.randf_range(-currShakeStrength, currShakeStrength), rng.randf_range(-currShakeStrength, currShakeStrength))
