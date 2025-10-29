extends Node

var playerName = ""
var numLevels = 5
var numLevelsCleared = 0
var currentLevel = 0
var hasSavedGame = false

var prevLevelWPM = 0
var prevLevelTime = 0
var prevLevelError = 0

func clearData():
	playerName = ""
	numLevels = 5
	numLevelsCleared = 0
	currentLevel = 0
	hasSavedGame = false

func saveGame():
	var jsonObj = {
		"playerName": playerName,
		"numLevelsCleared": numLevelsCleared
	}
	var jsonstring = JSON.stringify(jsonObj)
	#print(jsonstring)
	var saveFile = FileAccess.open("user://mtt3.sav", FileAccess.WRITE)
	
	saveFile.store_line(jsonstring)
	
func loadGame():
	if(!FileAccess.file_exists("user://mtt3.sav")):
		print("No Save File")
		hasSavedGame = false
	else:
		var saveFile = FileAccess.open("user://mtt3.sav", FileAccess.READ)
		
		while(saveFile.get_position() < saveFile.get_length()):
			var jsonString = saveFile.get_line()
			var json = JSON.new()
			var parseResult = json.parse(jsonString)
			var data = json.get_data()
			#print(data)
			#print(data.numLevelsCleared)
			#print(data.playerName)
			if(data):
				numLevelsCleared = data.numLevelsCleared
				playerName = data.playerName
				print("Good Save File")
				hasSavedGame = true
				return
			else:
				print("Bad Save File")
				hasSavedGame = false
				return
		
		print("Blank Save File")
	
