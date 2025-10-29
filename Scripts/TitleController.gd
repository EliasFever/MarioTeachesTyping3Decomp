extends Node

@export var NewGamePanel: Control
@export var ContinueButton: Button
@export var LogoNormal: Control
@export var LogoZ: Control

@export var BlackFade: Node
var fadeTime = 0.75

# Called when the node enters the scene tree for the first time.
func _ready():
	
	BlackFade.FadeFromBlack()
	if(!MenuMusicPlayer.IsPlaying()):
		MenuMusicPlayer.Play()
	
	GlobalGameData.loadGame()
	
	if(GlobalGameData.playerName.to_lower() == "zucchini"):
		LogoNormal.visible = false
		LogoZ.visible = true
		print("What the HELL?")
	else:
		LogoNormal.visible = true
		LogoZ.visible = false
	
	if(GlobalGameData.hasSavedGame):
		ContinueButton.disabled = false
	else:
		ContinueButton.disabled = true
		ContinueButton.get_node("Label").set("theme_override_colors/font_color", Color(0.5, 0.5, 0.5))
		ContinueButton.get_node("DisableOverlay").visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func newGame():
	if(GlobalGameData.hasSavedGame):
		NewGamePanel.visible = true
	else:
		BlackFade.FadeToBlack("res://Scenes/NameEntry.tscn")

func continueGame():
	BlackFade.FadeToBlack("res://Scenes/LevelSelect.tscn")

func _on_new_game_button_button_up():
	newGame()

func _on_continue_button_button_up():
	continueGame()


func _on_no_button_button_up():
	NewGamePanel.visible = false


func _on_yes_button_button_up():
	GlobalGameData.clearData()
	BlackFade.FadeToBlack("res://Scenes/NameEntry.tscn")


func _on_quit_back_button_up():
	get_tree().quit()
