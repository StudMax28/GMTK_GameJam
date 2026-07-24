class_name DamageObject
extends Area2D

@export var speed_normal = 200.0
@export var speed_flying = 300.0
@export var gravity_min = 100.0
@export var gravity_max = 200.0
var velocity := Vector2.ZERO
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var apply_gravity = false

func _ready() -> void:
	gravity = randf_range(gravity_min, gravity_max)
func set_direction(dir: Vector2, use_gravity: bool) -> void:
	apply_gravity = use_gravity
	if apply_gravity == true:
		velocity = dir * speed_flying
	else:
		velocity = dir * speed_normal
	
func _physics_process(delta: float) -> void:
	if apply_gravity:		
		velocity.y += gravity * delta
	
	# Bewegt den Stein absolut zuverlässig jeden Frame
	global_position += velocity * delta

func play_bounce() -> void:
	animation_player.play("bounce_stone")
	
func destroy() -> void:
	queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
