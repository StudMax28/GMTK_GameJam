class_name PhysicsMovement
extends MovementComponent


@export var SPEED: float = 400.0
@export var JUMP_VELOCITY: float = -900.0
@export var ACCELERATION: float = 1500.0      
@export var AIR_ACCELERATION: float = 800.0    
@export var FRICTION: float = 2000.0           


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
		var accel: float = ACCELERATION if on_floor else AIR_ACCELERATION
		velocity.x = move_toward(velocity.x, direction * SPEED, accel * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)

	return velocity
