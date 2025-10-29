extends Node

@export var BlackFade: Node

var currSelection = 0

@export var btsPics: Array[TextureRect] = []

# Called when the node enters the scene tree for the first time.
func _ready():
	showPic()
	BlackFade.FadeFromBlack()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func showPic():
	var i = 0
	while(i < btsPics.size()):
		btsPics[i].visible = false
		i+=1
	btsPics[currSelection].visible = true

func _on_button_next_button_up():
	currSelection += 1
	if(currSelection >= btsPics.size()):
		currSelection = 0
	showPic()

func _on_button_prev_button_up():
	currSelection -= 1
	if(currSelection < 0):
		currSelection = btsPics.size()-1
	showPic()

func _on_button_back_button_up():
	BlackFade.FadeToBlack("res://Scenes/Title.tscn")
