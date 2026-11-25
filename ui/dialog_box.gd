extends Control

signal dialog_finished

@onready var text: RichTextLabel = $Panel/VBoxContainer/HBoxContainer/RichTextLabel
@onready var next_btn: Button = $Panel/VBoxContainer/Button
@onready var speaker_texture_node = $Panel/VBoxContainer/HBoxContainer/TextureRect

var lines = []
var current_line = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_btn.pressed.connect(_on_button_pressed)
	hide()

func start(new_lines: Array[Variant], speaker_name: String = "robot"):
	lines = new_lines
	current_line = 0
	
	speaker_texture_node.texture = load("res://assets/sprites/ui/speaker_previews/{0}.png".format([speaker_name]))
	
	if lines.is_empty():
		return
		
	show()
	_exec_line()
	
func _exec_line():
	var line = lines[current_line]
	_display_current_line(_get_line_content(line))
	_emit_current_line(_get_line_signal(line))

func _get_line_content(line):
	# if line is a dictionary, return content from dictionary, otherwise line is a string
	if typeof(line) == TYPE_DICTIONARY:
		return line["content"]
	return line

func _get_line_signal(line):
	if typeof(line) == TYPE_DICTIONARY:
		return line["signal"]
	return null

func _emit_current_line(line_signal):
	if line_signal != null and typeof(line_signal) == TYPE_SIGNAL:
		line_signal.emit()

func _display_current_line(line_content):
	if typeof(line_content) != TYPE_STRING:
		return
	text.text = line_content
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
		
	_exec_line()
