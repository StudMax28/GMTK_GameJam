class_name AttackComponent
extends Node2D

@export var projectile: PackedScene


func attack() -> void:
	var _projectile = projectile.instantiate()
	_projectile.global_position = self.get_parent().global_position
	get_tree().current_scene.add_child(_projectile)
	
	
