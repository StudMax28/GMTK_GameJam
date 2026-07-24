class_name DamageObject
extends Area2D

@export var speed_normal = 200.0
@export var speed_flying = 300.0
@export var gravity_min = 100.0
@export var gravity_max = 200.0
var velocity := Vector2.ZERO
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var color_rect: ColorRect = $ColorRect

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
func sprites() -> void:
	if apply_gravity == true:
		sprite_2d.show()
		color_rect.hide()
	else:
		sprite_2d.hide()
		color_rect.show()
func play_bounce() -> void:
	animation_player.play("bounce_stone")
	
func destroy() -> void:
	cpu_particles_2d.reparent(get_parent())
	cpu_particles_2d.emitting = true
	cpu_particles_2d.finished.connect(cpu_particles_2d.queue_free)
	queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
