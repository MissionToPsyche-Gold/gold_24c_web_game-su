extends TextureButton

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(func(): get_tree().call_group("pause_menu", "toggle_pause"))
	
