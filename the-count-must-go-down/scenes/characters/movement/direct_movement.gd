class_name DirectMovement
extends MovementComponent

const SPEED: float = 300.0
const JUMP_VELOCITY: float = -400.0


func apply_movement(
	velocity: Vector2,
	direction: float,
	jump_pressed: bool,
	on_floor: bool,
	delta: float
) -> Vector2:

	if jump_pressed and on_floor:
		velocity.y = JUMP_VELOCITY

	if direction != 0.0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)

	return velocity
