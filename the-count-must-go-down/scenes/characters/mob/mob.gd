extends CharacterBody2D

@onready var members: Node2D = $Members


@export var movement_component: MovementComponent
@export var attack_component: AttackComponent


@export var gravity := 1200.0
@export var fall_multiplier := 2.0
@export var low_jump_multiplier := 3.0
@export var max_fall_speed := 900.0



func _ready() -> void:
	return

func _physics_process(delta: float) -> void:
	var direction: float = Input.get_axis("mob_left", "mob_right")
	var jump_pressed: bool = Input.is_action_just_pressed("mob_up")
	var attack_pressed: bool = Input.is_action_just_pressed("mob_attack")

	if movement_component != null:
		velocity = movement_component.apply_movement(
			velocity, direction, jump_pressed, is_on_floor(), delta
		)

	if attack_component != null and attack_pressed:
		attack_component.attack()

	if !is_on_floor():
		if velocity.y > 0:
			velocity.y += gravity * fall_multiplier * delta
		elif !Input.is_action_pressed("mob_up"):
			velocity.y += gravity * low_jump_multiplier * delta
		else:
			velocity.y += gravity * delta

		velocity.y = min(velocity.y, max_fall_speed)

	move_and_slide()
