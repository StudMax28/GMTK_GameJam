class_name DamageObject
extends Area2D

const speed = 200.0
var velocity := Vector2.ZERO
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var apply_gravity = false

func _ready() -> void:
	gravity = randf_range(40.0,85.0)
func set_direction(dir: Vector2) -> void:
	velocity = dir * speed
	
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
