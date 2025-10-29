extends RichTextLabel

var shouldMove = false

var timeSinceStart = 0

var originalString = ""

var myColor = Color.ORANGE_RED

var flip = false
var flipTime = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	originalString = self.text
	#print(myColor.to_html())
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(shouldMove):
		timeSinceStart += delta
		if(timeSinceStart > 60):
			self.text = "[outline_size=5][outline_color=black]If you are typing something else and nothing is happening the game probably messed up sorry.[/outline_color][/outline_size]"
		elif(timeSinceStart > 20):
			#print("FLASH")
			if(flip):
				self.text = "[color=yellow]" + originalString + "[/color]"
			else:
				self.text = "[color=orange_red]" + originalString + "[/color]"
			flipTime += delta
			if(flipTime > 0.5):
				flipTime = 0
				flip = !flip
		elif(timeSinceStart > 10):
			if(self.position.y > 260):
				self.position.y -= delta * 30
			else:
				self.position.y = 260


