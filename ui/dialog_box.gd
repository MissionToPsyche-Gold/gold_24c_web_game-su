extends Control

signal dialog_finished

@onready var text: RichTextLabel = $Panel/VBoxContainer/HBoxContainer/RichTextLabel
@onready var next_btn: Button = $Panel/VBoxContainer/Button
@onready var speaker_texture_node = $Panel/VBoxContainer/HBoxContainer/TextureRect

var lines: Array[String] = []
var current_line = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_btn.pressed.connect(_on_button_pressed)
	hide()

func start(new_lines: Array[String], speaker_name: String = "robot"):
	lines = new_lines
	current_line = 0
	
	speaker_texture_node.texture = load("res://assets/sprites/ui/speaker_previews/{0}.png".format([speaker_name]))
	
	if lines.is_empty():
		return
		
	show()
	_display_current_line()

func _display_current_line():
	text.text = lines[current_line]
	next_btn.text = ("Finish" if _on_last_line() else "Next")
	
func _dialog_finished():
	return current_line == lines.size()

func _on_last_line():
	return current_line == lines.size() - 1

func _on_button_pressed() -> void:
	current_line += 1
	
	if _dialog_finished():
		hide()
		dialog_finished.emit()
		return
		
	_display_current_line()		
