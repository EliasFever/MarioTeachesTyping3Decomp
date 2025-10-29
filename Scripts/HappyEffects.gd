extends Node

var alpha = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	for child in get_children():
		if child is Sprite2D:
			child.modulate.a = 0
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	for child in get_children():
		if child is Sprite2D:
			child.modulate.a = alpha
