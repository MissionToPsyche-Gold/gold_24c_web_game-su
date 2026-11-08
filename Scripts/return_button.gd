extends Button

@export var scene_name: String = "main"

func _ready() -> void:
	pass # Replace with function body.


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/{0}.tscn".format([scene_name]))
