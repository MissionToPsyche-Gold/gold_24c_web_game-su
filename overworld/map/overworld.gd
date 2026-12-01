extends Node2D

@onready var dialog_box = $DialogBox

func _ready() -> void:
	if !GameState.overworld_intro_displayed:
		var entries: Array[DialogEntry]
		entries.assign(DialogStorage.dialog["overworld"]["intro"])
		dialog_box.start(entries)
	GameState.overworld_intro_displayed = true


func _process(_delta: float) -> void:
	pass
