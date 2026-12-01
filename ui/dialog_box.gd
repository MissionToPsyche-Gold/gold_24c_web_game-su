extends Control

signal dialog_finished

@onready var text: RichTextLabel = $Panel/VBoxContainer/HBoxContainer/RichTextLabel
@onready var next_btn: Button = $Panel/VBoxContainer/Button
@onready var speaker_texture_node = $Panel/VBoxContainer/HBoxContainer/TextureRect

var dialog_entries: Array[DialogEntry]
var current_entry_index = 0

var lines = []
var current_line_index = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_btn.pressed.connect(_on_button_pressed)
	hide()

func _init_state(entries: Array[DialogEntry]):
	dialog_entries = entries
	current_entry_index = 0
	lines = entries[current_entry_index]["lines"]
	current_line_index = 0

func _set_preview_image(entry: DialogEntry):
	var speaker_name = entry["speaker"]
	
	speaker_texture_node.texture = load("res://assets/sprites/ui/speaker_previews/{0}.png".format([speaker_name]))

func start(entries: Array[DialogEntry]):
	_init_state(entries)
	_set_preview_image(dialog_entries[current_entry_index])
	
	if lines.is_empty():
		return
		
	show()
	_exec_line()
	
func _exec_line():
	var line = lines[current_line_index]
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
	return current_entry_index == dialog_entries.size()

func _entry_finished():
	return current_line_index == lines.size()

func _on_last_line():
	return current_line_index == lines.size() - 1

func _on_last_entry():
	return current_entry_index == dialog_entries.size() - 1

func _next_entry():
	current_entry_index += 1
	current_line_index = 0
	lines = dialog_entries[current_entry_index]["lines"]
	_set_preview_image(dialog_entries[current_entry_index])

func _on_button_pressed() -> void:
	current_line_index += 1
	
	if _entry_finished():
		if _on_last_entry():
			current_entry_index += 1
		else:
			_next_entry()
		
	if _dialog_finished():
		hide()
		dialog_finished.emit()
		return
		
	_exec_line()
