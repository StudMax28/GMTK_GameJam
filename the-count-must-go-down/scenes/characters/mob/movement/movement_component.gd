class_name MovementComponent
extends Node

func apply_movement(
	velocity: Vector2,
	direction: float,
	jump_pressed: bool,
	on_floor: bool,
	delta: float
) -> Vector2:
	return velocity
