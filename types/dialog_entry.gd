class_name DialogEntry

var speaker: String
# a line can either be a string or a dictionary with "content" and "signal" entries
var lines: Array[Variant]

func _init(speaker_val: String, lines_val: Array[Variant]):
	speaker = speaker_val
	lines = lines_val
