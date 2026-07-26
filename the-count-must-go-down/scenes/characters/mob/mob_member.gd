extends Node2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export var sounds: Array[AudioStream] = []

@export var appearance: Array[Texture2D] = []

const LAUNCH_SPEED: float = 800.0
const LAUNCH_DURATION: float = 4
const LAUNCH_DIRECTION := Vector2(-0.3, -1.0) 

func _ready() -> void:
	assign_appearance()

func launch() -> void:
	animation_player.play("die")
	play_random_sound()

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(
		self,
		"position",
		position + LAUNCH_DIRECTION.normalized() * LAUNCH_SPEED * LAUNCH_DURATION,
		LAUNCH_DURATION
	)
	tween.tween_callback(queue_free)

func assign_appearance():
	self.sprite_2d.texture = appearance.pick_random()

func play_random_sound():
	if sounds.is_empty():
		return

	audio_player.stream = sounds.pick_random()
	audio_player.play()
