extends Node


var time: float = 0.0


const pixels_per_x = 10; # zoom on x
const pixels_per_y = 50; # zoom on y

var freq = 1
var mag = 1

var currentPhase = 0
var pi = 3.14159265359

func _process(delta):
	var point : Vector2

	time += delta

	#var fm_signal = sin(time * freq) * mag
	
	#freq += delta 
	
	if(freq < 0):
		freq = 0
	
	#print(freq)
	
	currentPhase += (delta * freq);

	if(currentPhase >= 2*pi):
		currentPhase -= 2*pi

	var fm_signal = sin( currentPhase ) * 0.5
	
	point.y = pixels_per_y * (fm_signal)
	point.x = pixels_per_x * (time)
	

	$Line2D.add_point(point)
	
	$Sprite2D.position.y = point.y
	
func _unhandled_input(event):
	if (event is InputEventKey and event.is_pressed()):
		if(event.keycode == KEY_UP):
			freq += 0.2
		elif(event.keycode == KEY_DOWN):
			freq -= 0.2
