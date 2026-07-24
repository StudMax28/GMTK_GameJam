class_name AttackComponent
extends Node2D

@export var projectile: PackedScene
@export var attack_speed: float = 1.0

@onready var attack_timer: Timer = $Timer


func _ready() -> void:
	attack_timer.wait_time = attack_speed

func attack() -> bool:
	if !attack_timer.is_stopped():
		return false

	var _projectile = projectile.instantiate()
	_projectile.global_position = self.global_position
	get_tree().current_scene.add_child(_projectile)
	attack_timer.start()
	return true
	
