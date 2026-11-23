class_name LocationData
extends Resource

@export var location_id: String = ""
@export var display_name: String = ""
@export_multiline var description: String = ""
@export var planet_texture: Texture2D
@export var background_texture: Texture2D
@export_file("*.tscn") var minigame_scene_path: String = ""


# Placeholder/template for all locations
# so that they can all share one location preview
# and display their own data/customized whatever
# How to:
# 1. Create new Resource file type in data folder
# 3. In the inspector panel for the new tres file,
#    add location id, name, description, picture, etc.
#    For minigames: connect the minigame scene field to its corresponding minigame scene
