extends CanvasLayer
@onready var popup: Control = $Popup

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	popup.visible = false
	
	# Automatically closes & unpauses whenever ANY script changes the scene
	get_tree().scene_changed.connect(resume)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if get_tree().current_scene and get_tree().current_scene.scene_file_path == "res://scenes/main_menu.tscn":
			return
		
		toggle_pause()
		get_viewport().set_input_as_handled()

func toggle_pause() -> void:
	var should_pause := not get_tree().paused
	get_tree().paused = should_pause
	popup.visible = should_pause

func resume() -> void:
	get_tree().paused = false
	popup.visible = false

func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
