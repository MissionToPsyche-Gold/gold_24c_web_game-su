extends Control

@onready var dialog_box = $DialogBox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var lines: Array[String] = [
		"You have reached the Psyche Asteroid!",
		"Thanks for playing!"
	]
	dialog_box.start(lines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/main_menu.tscn")
