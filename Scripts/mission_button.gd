extends TextureButton

@export var scene_name: String = "main_menu"


#Click mask approach adapted from u/softgripper on r/godot:
#https://www.reddit.com/r/godot/comments/1fpj0u2/
func _ready() -> void:
	if texture_normal:
		var bitmap := BitMap.new()
		bitmap.create_from_image_alpha(texture_normal.get_image(), 0.5)
		texture_click_mask = bitmap
	pivot_offset = size / 2


func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	print("going to scene: {0}".format([scene_name]))
	get_tree().change_scene_to_file("res://scenes/{0}.tscn".format([scene_name]))

func _on_mouse_entered() -> void:
	modulate = Color(2.0,2.0,2.0)
	scale = Vector2(1.1, 1.1)

func _on_mouse_exited() -> void:
	modulate = Color(1.0, 1.0, 1.0, 1.0)
	scale = Vector2(1.0, 1.0)
	
