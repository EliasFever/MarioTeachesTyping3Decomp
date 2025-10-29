extends Panel

var paused = false
var canPause = true

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _unhandled_input(event):
	if (event is InputEventKey and event.is_pressed() && !event.echo):
		if(event.keycode == KEY_ESCAPE):
			handlePause()

func handlePause():
	if(canPause):
		if(paused):
			UnPauseGame()
		else:
			PauseGame()
	else:
		UnPauseGame()

func PauseGame():
	Engine.time_scale = 0
	get_tree().paused = true
	paused = true
	self.visible = true

func UnPauseGame():
	Engine.time_scale = 1
	get_tree().paused = false
	paused = false
	self.visible = false

func _on_button_quit_button_up():
	Engine.time_scale = 1
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/LevelSelect.tscn")


func _on_button_continue_button_up():
	UnPauseGame()
