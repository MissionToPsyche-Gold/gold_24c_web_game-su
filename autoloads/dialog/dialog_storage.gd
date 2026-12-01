extends Node

var dialog = {
	"overworld": {
		"intro": [
			DialogEntry.new("robot", [
				"Welcome! What you see here is a map of all the locations we can explore.",
					{"content": "You can select a location by clicking on it.", "signal": DialogSignals.overworld_locations_introduced},
					"Have fun!"				
			]),
		]
	},
	"mars": {
		"intro": [
			DialogEntry.new("robot", [
				"We have arrived at Mars, the fourth planet from the sun!",
				"Mars is occupied by Rovers, NASA devices that study materials on this planet"
			]),
			DialogEntry.new("rover", [
				"Hi, I'm the NASA Perserverance Rover! Nice to meet you!",
				"Would you like to see a demonstration of what I do?"
			])
		]
	}
}
