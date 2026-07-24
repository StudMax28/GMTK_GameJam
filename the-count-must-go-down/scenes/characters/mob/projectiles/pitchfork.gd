extends Area2D

var speed: float = 600.0

@export var sfx_throw: AudioStream
@export var sfx_hit: AudioStream

@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	play_sfx(sfx_throw)

func _physics_process(delta: float) -> void:
	position.x += speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	await get_tree().create_timer(1.0).timeout
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area is DamageObject:
		area.destroy()
		animation_player.play("hit")
		await get_tree().create_timer(1.0).timeout
		queue_free()

func play_sfx(sfx: AudioStream) -> void:
	audio_player.stream = sfx
	audio_player.play()
