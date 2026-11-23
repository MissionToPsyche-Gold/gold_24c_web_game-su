extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_about_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/about_game.tscn")


func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/credits.tscn")

func _on_psyche_mission_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/psyche_mission_about.tscn")


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/main_menu.tscn")
