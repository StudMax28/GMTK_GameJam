extends Node

@export var timer_label: RichTextLabel 
@export var timer: Timer 
@export var spawn_point_rocks: Node2D
@export var oben_texture_progress_bar: TextureProgressBar 
@export var unten_texture_progress_bar_2: TextureProgressBar 
@export var links_texture_progress_bar_3: TextureProgressBar 
@export var rechts_texture_progress_bar_4: TextureProgressBar 
#@export var max_time := 300.0
@export var time_bar : ProgressBar

@export_group("SFX")
@export var sounds: Array[AudioStream] = []
@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var swipe_player: AnimationPlayer = $"../CanvasLayer/MarginContainer/MarginContainer/VBoxContainer/SwipePlayer"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

const DAMAGE_OBJECT = preload("uid://bt37x0j3i2ab4")

var gravity_on := false
var cooldown_attack_1 := 0.0
var cooldown_attack_2 := 0.0
var cooldown_attack_3 := 0.0
var cooldown_attack_4 := 0.0

var can_trashtalk: bool = true
@onready var trashtalk_timer: Timer = $AudioStreamPlayer2D/TrashtalkTimer
var trashtalk_counter: bool = false


func _ready() -> void:
	timer.set_wait_time(GameManager.start_time)
	time_bar.max_value = GameManager.max_time
	time_bar.value = timer.time_left
	timer.start()
	links_texture_progress_bar_3.max_value = GameManager.CoolDown_A_1_Max
	oben_texture_progress_bar.max_value = GameManager.CoolDown_A_2_Max
	rechts_texture_progress_bar_4.max_value = GameManager.CoolDown_A_3_Max
	unten_texture_progress_bar_2.max_value = GameManager.CoolDown_A_4_Max
func _physics_process(delta: float) -> void:
	if cooldown_attack_1 > 0.0:
		cooldown_attack_1 -= delta		
		#if cooldown_attack_1 <= 0.0:
		#	cooldown_attack_1 = 0.0
		#	swipe_player.play("swipe_links")
	links_texture_progress_bar_3.value = GameManager.CoolDown_A_1_Max - cooldown_attack_1
	if cooldown_attack_2 > 0.0:
		cooldown_attack_2 -= delta
	oben_texture_progress_bar.value = GameManager.CoolDown_A_2_Max - cooldown_attack_2
	if cooldown_attack_3 > 0.0:
		cooldown_attack_3 -= delta
	rechts_texture_progress_bar_4.value = GameManager.CoolDown_A_3_Max - cooldown_attack_3
	if cooldown_attack_4 > 0.0:
		cooldown_attack_4 -= delta
	unten_texture_progress_bar_2.value = GameManager.CoolDown_A_4_Max - cooldown_attack_4
	
	
	if Input.is_action_just_pressed("Count_Attack_1"):
		if cooldown_attack_1 <= 0.0:
			gravity_on = false
			shoot(Vector2.LEFT,1, false, 1)
			cooldown_attack_1 = GameManager.CoolDown_A_1_Max
			timer.reduce_time(GameManager.Cost_A_1)
	elif Input.is_action_just_pressed("Count_Attack_2"):
		if cooldown_attack_2 <= 0.0:
			var richtung_links_oben = Vector2(-1, -1).normalized()
			gravity_on = true
			shoot(richtung_links_oben,1, false, 2)
			timer.reduce_time(GameManager.Cost_A_2)
			cooldown_attack_2 = GameManager.CoolDown_A_2_Max
	elif Input.is_action_just_pressed("Count_Attack_3"):
		if cooldown_attack_3 <= 0.0:
			var richtung_links_oben = Vector2(-1, -1).normalized()
			gravity_on = true
			shoot(richtung_links_oben,GameManager.count_max_A_4, false, 3)
			timer.reduce_time(GameManager.Cost_A_3)
			cooldown_attack_3 = GameManager.CoolDown_A_3_Max
	elif Input.is_action_just_pressed("Count_Attack_4"):
		if cooldown_attack_4 <= 0.0:
			gravity_on = false
			timer.reduce_time(GameManager.Cost_A_4)
			shoot(Vector2.LEFT,1, true, 4)
			cooldown_attack_4 = GameManager.CoolDown_A_4_Max
			
	
	timer_label.text = "%d" % ceil(timer.time_left)
	time_bar.value = timer.time_left
	#if timer.time_left > GameManager.max_time:
	#	timer.stop()
	#	timer.wait_time = GameManager.max_time
	#	timer.start()
	
	if timer.time_left <= 0.0:
		GameManager.mob_win()
	if Input.is_action_just_pressed("count_trashtalk") && can_trashtalk:
		trashtalk()
		if trashtalk_counter:
			timer.add_time(10.0)


func shoot(direction: Vector2, count: int, should_rotate: bool, attack_id: int):
	if count == 1:
		var stone = DAMAGE_OBJECT.instantiate()
		stone.global_position = spawn_point_rocks.global_position		
		stone.set_direction(direction, gravity_on)
		get_parent().add_child(stone)
		if attack_id == 1:
			stone.sprites(attack_id)
		elif attack_id == 2:
			stone.sprites(attack_id)
		if should_rotate == true:
			stone.play_bounce()
	elif count == GameManager.count_max_A_4:
		for i in range(GameManager.count_max_A_4):
			var stone1 = DAMAGE_OBJECT.instantiate()
			stone1.scale = Vector2(0.3,0.3)
			stone1.global_position = spawn_point_rocks.global_position
			stone1.set_direction(Vector2(-randf_range(0.5, 1.0),-randf_range(0.5, 1.0)), gravity_on)		
			get_parent().add_child(stone1)
			stone1.sprites(attack_id)
			stone1.sprite_2d.texture = stone1.stones.pick_random()

func play_random_sound():
	if sounds.is_empty():
		return
	audio_player.stream = sounds.pick_random()
	audio_player.play()

func trashtalk():
	play_random_sound()
	can_trashtalk = false
	trashtalk_timer.start()

func _on_timer_timeout() -> void:
	can_trashtalk = true

func won() -> void:
	animation_player.play("won")

func _on_mob_got_hit() -> void:
	trashtalk_counter = true
	await get_tree().create_timer(1).timeout
	trashtalk_counter = false
