extends Label



@export var text_options: Array[String] =[""]
@export var is_random: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !is_random:
		text = text_options[0]
	else:
		text = text_options.pick_random()
