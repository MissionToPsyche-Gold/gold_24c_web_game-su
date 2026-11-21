extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#Below will move the scene to the selected filepath to another scene
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/overworld.tscn")

#We'll figure this one out later
func _on_options_pressed() -> void:
	print("options")

func _on_credits_pressed() -> void:
	# Or pass a custom duration (e.g., a slower 1.2-second fade)
	FadeTransition.change_scene("res://scenes/main_menu.tscn")
	# get_tree().change_scene_to_file("res://scenes/extras.tscn")

#Closes game
func _on_exit_pressed() -> void:
	print("exit")
	get_tree().quit()
