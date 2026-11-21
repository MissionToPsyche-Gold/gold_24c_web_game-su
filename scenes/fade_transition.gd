extends CanvasLayer

# USAGE:
# cp the line below into the origin scene when you want to 
# change scenes with fade to black transition 
# (half a second default time):
# FadeTransition.change_scene("res://scenes/scene_name.tscn", optional_time)

@onready var color_rect: ColorRect = $ColorRect

func _ready() -> void:
	# starts transparent
	color_rect.modulate.a = 0.0

func change_scene(target_scene: String, duration: float = 0.5) -> void:
	# block buttons/clicks/actions while transitioning
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	# fade to black
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, duration)
	await tween.finished
	
	# Switch
	get_tree().change_scene_to_file(target_scene)
	
	# Fade back in/reveal other scene
	var fade_in = create_tween()
	fade_in.tween_property(color_rect, "modulate:a", 0.0, duration)
	await fade_in.finished
	
	# allow buttons/clicks again
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
