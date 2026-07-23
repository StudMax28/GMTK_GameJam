extends Node2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

const LAUNCH_SPEED: float = 800.0
const LAUNCH_DURATION: float = 1.5
const LAUNCH_DIRECTION := Vector2(-0.3, -1.0)  # up + a bit left

func launch() -> void:
	animation_player.play("die")

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(
		self,
		"position",
		position + LAUNCH_DIRECTION.normalized() * LAUNCH_SPEED * LAUNCH_DURATION,
		LAUNCH_DURATION
	)
	tween.tween_callback(queue_free)
