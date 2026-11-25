extends CanvasLayer

@onready var popup: Control = $Popup

const NO_PAUSE_SCENES: Array[String] = [
	"res://screens/main_menu.tscn",
	"res://screens/ending_screen.tscn"
]

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	popup.visible = false
	
	get_tree().scene_changed.connect(resume)

func can_pause() -> bool:
	var current := get_tree().current_scene
	if current == null:
		return false
	return current.scene_file_path not in NO_PAUSE_SCENES

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if not can_pause():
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
	get_tree().change_scene_to_file("res://screens/main_menu.tscn")
	

#Currently updates volume
func _process(delta: float) -> void:
	volume_update()

#Sends data from audio bar to audio manager
func volume_update():
	var music_volume = $"Popup/CenterContainer/Panel/VBoxContainer/Music Bar"
	AudioManager.music_volume = music_volume.value
