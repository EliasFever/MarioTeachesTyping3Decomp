extends Node

@export var BlackFade: Node
var fadeTime = 0.75

# Called when the node enters the scene tree for the first time.
func _ready():
	BlackFade.FadeFromBlack()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_button_quit_button_up():
	get_tree().quit()


func _on_button_bonus_button_up():
	BlackFade.FadeToBlack("res://Scenes/Bonus.tscn")
