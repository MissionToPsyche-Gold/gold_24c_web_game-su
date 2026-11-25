extends Label

const FACTS_FILE := "res://data/facts.json"

@export var text_options: Array[String] =[""]
@export var is_random: bool = false
# Key in data/facts.json. If set, facts load from there instead of text_options.
@export var location_id: String = ""

var index := 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if location_id != "":
		var all_facts: Dictionary = load(FACTS_FILE).data
		text_options.assign(all_facts[location_id])
	if !is_random:
		text = text_options[0]
	else:
		index = randi() % text_options.size()
		text = text_options[index]

#Shows facts in order stored
func _on_next_fact_button_pressed() -> void:
	index += 1
	if index >= text_options.size():
		index = 0
	text = text_options[index]
