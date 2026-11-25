extends Node2D

@onready var dialog_box = $DialogBox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialog_box.start(DialogStorage.dialog["overworld"]["intro"])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
