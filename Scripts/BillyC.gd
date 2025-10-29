extends Node

var originalRot = 0

var time:float = 0.0

var freq:float = 10
var mag = 0.1

var normalFreq:float = 6
var fastFreq:float = 40

var normalMag:float = 0.1
var fastMag:float = 0.4

var speaking = false
var speakingFlip = false

var currentPhase = 0
var pi = 3.14159265359

var freqOverRide = -1

var currScale = 0

var grow = false
var shrink = false

var growShrinkSpeed = 6

# Called when the node enters the scene tree for the first time.
func _ready():
	originalRot = self.rotation


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if(freqOverRide > -1):
		freq = freqOverRide
	elif(speaking):
		freq = fastFreq
	else:
		freq = normalFreq
	
	currentPhase += (delta * freq);
	
	if(currentPhase >= 2*pi):
		currentPhase -= 2*pi
	
	time += delta
	self.rotation = originalRot + sin(currentPhase) * mag
	
	HandleGrowShrink(delta)
	
func StartSpeaking():
	if(!speakingFlip):
		#print("StartSpeaking()")
		speaking = true
		speakingFlip = true

func EndSpeaking():
	if(speakingFlip):
		#print("EndSpeaking()")
		speaking = false
		speakingFlip = false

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
