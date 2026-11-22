extends TextureButton

const NO_PAUSE_SCENES: Array[String] = [
	"res://screens/main_menu.tscn",
	"res://screens/ending_screen.tscn" 
]

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(func(): get_tree().call_group("pause_menu", "toggle_pause"))
	
	get_tree().scene_changed.connect(_update_visibility)
	_update_visibility()

func _update_visibility() -> void:
	await get_tree().process_frame
	var current := get_tree().current_scene
	visible = current != null and current.scene_file_path not in NO_PAUSE_SCENES
