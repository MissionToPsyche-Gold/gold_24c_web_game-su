extends RigidBody2D

@export var thrust_force: float = 65.0

# Used this (video 7:23)
# Source: https://www.youtube.com/watch?v=XSFkAzXQSWE
func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		apply_central_force(Vector2(0, -thrust_force))
