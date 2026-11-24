extends RigidBody2D

@export var thrust_force: float = 300.0
@export var turn_torque: float = 500.0

# Used this (video 7:23) and torque (video 9:05)
# Source: https://www.youtube.com/watch?v=XSFkAzXQSWE
func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		apply_central_force(Vector2(0, -thrust_force))
	if Input.is_action_pressed("ui_left"):
		apply_torque(-turn_torque)
	if Input.is_action_pressed("ui_right"):
		apply_torque(turn_torque)
