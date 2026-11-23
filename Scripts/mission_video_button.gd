extends Control

@export var scene_name: String = "main_menu"

func _ready() -> void:
	pivot_offset = size / 2
#Click mask approach adapted from u/softgripper on r/godot:
#https://www.reddit.com/r/godot/comments/1fpj0u2/

func _on_mouse_entered() -> void:
	modulate = Color(2.0,2.0,2.0)
	scale = Vector2(.18, .18)

func _on_mouse_exited() -> void:
	modulate = Color(1.0, 1.0, 1.0, 1.0)
	scale = Vector2(.15, .15)

func _on_button_pressed() -> void:
	print("going to scene: {0}".format([scene_name]))
	get_tree().change_scene_to_file("res://scenes/{0}.tscn".format([scene_name]))
