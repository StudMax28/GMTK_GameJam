extends CharacterBody2D

@onready var members: Node2D = $Members

@export var movement_component: MovementComponent
@export var attack_component: AttackComponent
@export var timer: Timer

@onready var multi_collider: CollisionShape2D = $HitArea/MultiCollider
@onready var single_collider: CollisionShape2D = $HitArea/SingleCollider
@onready var animation_player: AnimationPlayer = $AnimationPlayer


@export var gravity := 1400.0
@export var fall_multiplier := 2.0
@export var low_jump_multiplier := 3.0
@export var max_fall_speed := 900.0

signal has_died
signal has_attacked
signal got_hit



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
		if attack_component.attack():
			has_attacked.emit()


	if !is_on_floor():
		if velocity.y > 0:
			velocity.y += gravity * fall_multiplier * delta
		elif !Input.is_action_pressed("mob_up"):
			velocity.y += gravity * low_jump_multiplier * delta
		else:
			velocity.y += gravity * delta

		velocity.y = min(velocity.y, max_fall_speed)

	move_and_slide()


func _on_hit_area_area_entered(area: Area2D) -> void:
	if area is DamageObject:
		animation_player.play("hit")
		area.destroy()
		if members.get_child_count() > 0:
			var current_member = members.get_child(0)
			current_member.reparent(self)
			current_member.launch()
			got_hit.emit()
			
	
	if members.get_child_count() == 1:
		single_collider.process_mode = Node.PROCESS_MODE_INHERIT
		multi_collider.queue_free()
	
	if members.get_child_count() == 0:
		GameManager.count_win()
func won() -> void:
	animation_player.play("won")
