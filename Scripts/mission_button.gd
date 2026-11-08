extends TextureButton

@export var scene_name: String = "main_menu"

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	pass




func _on_pressed() -> void:
	print("going to scene: {0}".format([scene_name]))
	get_tree().change_scene_to_file("res://scenes/{0}.tscn".format([scene_name]))
