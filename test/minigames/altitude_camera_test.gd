extends GdUnitTestSuite

const CameraScript = preload("res://minigames/altitude_camera.gd")

var camera: Camera2D
var planet: Node2D


func before_test() -> void:
	planet = auto_free(Node2D.new())
	camera = auto_free(CameraScript.new())
	add_child(planet)
	add_child(camera)

	planet.global_position = Vector2.ZERO
	camera.planet = planet
	camera.surface_radius = 1950.0
	camera.half_zoom_altitude = 600.0
	camera.min_zoom = 0.6
	camera.zoom_speed = 1.5
	camera.zoom = Vector2.ONE


func test_zoom_near_surface() -> void:
	camera.global_position = Vector2(1500.0, 0.0)
	camera.zoom = Vector2(0.7, 0.7)

	for i in range(60):
		camera._process(0.1)

	assert_float(camera.zoom.x).is_equal_approx(1.0, 0.01)


func test_zoom_far_from_planet() -> void:
	camera.global_position = Vector2(50000.0, 0.0)
	camera.zoom = Vector2.ONE

	for i in range(60):
		camera._process(0.1)

	assert_float(camera.zoom.x).is_equal_approx(0.6, 0.01)
