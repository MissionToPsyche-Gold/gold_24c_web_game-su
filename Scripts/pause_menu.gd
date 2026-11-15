extends CanvasLayer

@onready var popup: Control = $Popup
@onready var pause_button: TextureButton = %PauseButton

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	popup.visible = false
	pause_button.pressed.connect(toggle_pause)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
		get_viewport().set_input_as_handled()

func toggle_pause() -> void:
	var should_pause := not get_tree().paused
	get_tree().paused = should_pause
	popup.visible = should_pause

func resume() -> void:
	get_tree().paused = false
	popup.visible = false
