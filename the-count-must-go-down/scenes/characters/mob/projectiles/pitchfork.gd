extends Area2D

var speed: float = 600.0

func _physics_process(delta: float) -> void:
	position.x += speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area is DamageObject:
		area.destroy()
		queue_free()
