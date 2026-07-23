extends Area2D

var speed: float = 600.0

func _physics_process(delta: float) -> void:
	position.x += speed * delta
