extends Node
#Tutorial followed by DevWorm
#https://www.youtube.com/watch?v=07Kyqqg31FI

var currentScene: String #renamed in camel case due to naming mixup
var music_volume: int
var SFX_volume: int
@onready var bg_music: AudioStreamPlayer = $BG_Music
 
#Currently handle scene change detection and volume updates
func _process(delta: float) -> void:
	update_volume()
	if get_tree().current_scene!= null && currentScene != get_tree().current_scene.scene_file_path:
		currentScene = get_tree().current_scene.scene_file_path
		play_music()

#Switches to a track based on keywords in scene filepath
func play_music():
	match currentScene:
		_ when "main_menu" in currentScene:
			bg_music["parameters/switch_to_clip"] = "MainMenu"
		_ when "overworld" in currentScene:
			bg_music["parameters/switch_to_clip"] = "Overworld"
		_ when "ending" in currentScene:
			bg_music["parameters/switch_to_clip"] = "Ending"
		_: pass

#Does exactly what it says
func update_volume():
	var bg_index = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(bg_index, AudioManager.music_volume)
