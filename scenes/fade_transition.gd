extends CanvasLayer

# USAGE:
# cp the line below into the origin scene when you want to 
# change scenes with fade to black transition 
# (half a second default time):
# FadeTransition.change_scene("res://scenes/scene_name.tscn", optional_time)

@onready var color_rect: ColorRect = $ColorRect
var is_transitioning: bool = false

func _ready() -> void:
	# starts transparent and lets clicks pass through
	color_rect.modulate.a = 0.0
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

func _input(_event: InputEvent) -> void:
	# block keyboard, mouse, and controller events while transitioning
	if is_transitioning:
		get_viewport().set_input_as_handled()

func change_scene(target_scene: String, duration: float = 0.5) -> void:
	# prevent double-triggering if called twice rapidly
	if is_transitioning:
		return
		
	is_transitioning = true
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	# fade to black
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, duration)
	await tween.finished
	
	# unpause (in case transition started from pause menu) and switch
	get_tree().paused = false
	get_tree().change_scene_to_file(target_scene)
	
	# Fade back in/reveal other scene
	var fade_in = create_tween()
	fade_in.tween_property(color_rect, "modulate:a", 0.0, duration)
	await fade_in.finished
	
	# allow buttons/clicks/inputs again
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	is_transitioning = false
