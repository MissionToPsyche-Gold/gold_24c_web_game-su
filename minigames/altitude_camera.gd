extends Camera2D

@export var planet: Node2D
@export var surface_radius: float = 2435.0
@export var half_zoom_altitude: float = 500.0
@export var min_zoom: float = 0.03
@export var zoom_speed: float = 3.0

func _process(delta: float) -> void:
	var altitude := global_position.distance_to(planet.global_position) - surface_radius
	var target := clampf(1.0 / (1.0 + maxf(altitude, 0.0) / half_zoom_altitude), min_zoom, 1.0)
	# Smoothly zoom toward the target instead of snapping.
	# Sources: https://docs.godotengine.org/en/stable/tutorials/math/interpolation.html
	#          https://www.youtube.com/watch?v=TWCFcv_Poc0&t=264s (4:24, same idea with slerp)
	zoom = zoom.lerp(Vector2(target, target), zoom_speed * delta)
