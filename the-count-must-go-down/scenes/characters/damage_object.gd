class_name DamageObject
extends RigidBody2D

const Throw_Force = 600.0
@onready var timer: Timer = $Timer

func set_direction(dir: Vector2) -> void:
	apply_central_impulse(dir * Throw_Force)
	
func destroy() -> void:
	queue_free()


func _on_timer_timeout() -> void:
	destroy()
