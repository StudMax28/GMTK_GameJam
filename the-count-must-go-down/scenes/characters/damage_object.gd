class_name DamageObject
extends Area2D

@export var speed_normal = 200.0
@export var speed_flying = 300.0
@export var gravity_min = 100.0
@export var gravity_max = 200.0
@export var barrel : CompressedTexture2D
@export var box : CompressedTexture2D
@export var tree : CompressedTexture2D
@export var box_collision : CollisionShape2D
@export var tree_collision : CollisionShape2D
@export var stones_collision : CollisionShape2D
@export var stone_01 : CompressedTexture2D
@export var stone_02 : CompressedTexture2D
@export var stone_03 : CompressedTexture2D
@export var stone_04 : CompressedTexture2D
@export var stone_05 : CompressedTexture2D
@onready var stones = [stone_01, stone_02, stone_03, stone_04, stone_05]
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
	global_position += velocity * delta

func sprites(id: int) -> void:
	if id == 1:
		sprite_2d.texture = box
		box_collision.show()
		box_collision.disabled = false
		tree_collision.hide()
		tree_collision.disabled = true
		stones_collision.hide()
		stones_collision.disabled = true
		animation_player.play("box")
	if id == 2:
		sprite_2d.texture = barrel
		box_collision.show()
		box_collision.disabled = false
		tree_collision.hide()
		tree_collision.disabled = true
		stones_collision.hide()
		stones_collision.disabled = true
		animation_player.play("barrel")
	if id == 3:
		box_collision.hide()
		box_collision.disabled = true
		tree_collision.hide()
		tree_collision.disabled = true
		stones_collision.show()
		stones_collision.disabled = false
		sprite_2d.texture = stones.pick_random()
		animation_player.play("stone_shower")
		
func play_bounce() -> void:
	sprite_2d.texture = tree
	box_collision.hide()
	box_collision.disabled = true
	tree_collision.show()
	tree_collision.disabled = false
	stones_collision.hide()
	stones_collision.disabled = true
	animation_player.play("bounce_stone")
	
func destroy() -> void:
	cpu_particles_2d.reparent(get_parent())
	cpu_particles_2d.emitting = true
	cpu_particles_2d.finished.connect(cpu_particles_2d.queue_free)
	queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
