extends Control

# data/[location].tres
@export var location_data: LocationData
# Set to true to link to preview screen.
@export var use_preview: bool = false
# All locations redirect to same location preview screen
@export_file("*.tscn") var preview_scene_path: String = "res://overworld/preview/location_preview.tscn"
# Scene for when use_preview is false or no LocationData is assigned
@export var scene_name: String = "main_menu"


func _ready() -> void:
	pivot_offset = size / 2
	DialogSignals.overworld_locations_introduced.connect(_on_overworld_locations_introduced)

func _highlight():
	modulate = Color(2.0, 2.0, 2.0)
	scale = Vector2(0.18, 0.18)

func _reset_highlight():
	modulate = Color(1.0, 1.0, 1.0, 1.0)
	scale = Vector2(0.15, 0.15)

func _on_overworld_locations_introduced():
	_highlight()
	
	await get_tree().create_timer(1.0).timeout
	
	_reset_highlight()

func _on_mouse_entered() -> void:
	_highlight()


func _on_mouse_exited() -> void:
	_reset_highlight()


func _on_button_pressed() -> void:
	# Only open the preview screen if LocationData is assigned AND use preview is checked
	if location_data != null and use_preview:
		print("opening preview for: {0}".format([location_data.display_name]))
		GameState.selected_location = location_data
		get_tree().change_scene_to_file(preview_scene_path)
	# Go directly to minigame
	elif location_data != null and location_data.minigame_scene_path != "":
		print("going directly to minigame: {0}".format([location_data.minigame_scene_path]))
		get_tree().change_scene_to_file(location_data.minigame_scene_path)
	# Else go to placeholder scene
	else:
		print("going to scene: {0}".format([scene_name]))
		get_tree().change_scene_to_file("res://{0}.tscn".format([scene_name]))
