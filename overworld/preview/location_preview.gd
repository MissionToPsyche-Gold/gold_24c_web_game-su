extends Control

# Grab references to the UI nodes in location_preview.tscn
@onready var background: TextureRect = $Background
@onready var planet_preview: TextureRect = $PlanetPreview
@onready var title_label: Label = $InfoPanel/TitleLabel
@onready var description_label: Label = $InfoPanel/DescriptionLabel
@onready var start_button: Button = $InfoPanel/StartButton

var _current_data: LocationData


func _ready() -> void:
	# read whichever location .tres file was stored from overworld screen
	_current_data = GameState.selected_location
	
	# overwrite placeholder UI elements with .tres data
	if _current_data != null:
		title_label.text = _current_data.display_name
		description_label.text = _current_data.description
		planet_preview.texture = _current_data.planet_texture
		
		# Only swap the background if this .tres file has a custom background assigned
		if _current_data.background_texture != null:
			background.texture = _current_data.background_texture
	
	start_button.pressed.connect(_on_start_pressed)


func _on_start_pressed() -> void:
	if _current_data != null and _current_data.minigame_scene_path != "":
		get_tree().change_scene_to_file(_current_data.minigame_scene_path)
	else:
		push_warning("No minigame_scene_path set in LocationData!")
