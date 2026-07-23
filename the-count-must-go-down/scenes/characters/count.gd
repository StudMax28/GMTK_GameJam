extends Node
@onready var timer_label: RichTextLabel = $"../CanvasLayer/MarginContainer/MarginContainer/Timer_Label"
@onready var timer: Timer = $"../Timer"
@onready var spawn_point_rocks: Node2D = $SpawnPointRocks
@onready var oben_texture_progress_bar: TextureProgressBar = $"../CanvasLayer/MarginContainer/MarginContainer/VBoxContainer/Oben_TextureProgressBar"
@onready var unten_texture_progress_bar_2: TextureProgressBar = $"../CanvasLayer/MarginContainer/MarginContainer/VBoxContainer/Unten_TextureProgressBar2"
@onready var links_texture_progress_bar_3: TextureProgressBar = $"../CanvasLayer/MarginContainer/MarginContainer/VBoxContainer/Links_TextureProgressBar3"
@onready var rechts_texture_progress_bar_4: TextureProgressBar = $"../CanvasLayer/MarginContainer/MarginContainer/VBoxContainer/Rechts_TextureProgressBar4"


const DAMAGE_OBJECT = preload("uid://bt37x0j3i2ab4")
const CoolDown_A_1_Max = 1.0
const CoolDown_A_2_Max = 2.0
const CoolDown_A_3_Max = 3.0



var gravity_on := false
var cooldown_attack_1 := 0.0
var cooldown_attack_2 := 0.0
var cooldown_attack_3 := 0.0
var cooldown_attack_4 := 0.0


func _ready() -> void:
	timer.set_wait_time(180.0)
	oben_texture_progress_bar.max_value = CoolDown_A_2_Max
	unten_texture_progress_bar_2.max_value = CoolDown_A_3_Max
	rechts_texture_progress_bar_4.max_value = CoolDown_A_2_Max
	links_texture_progress_bar_3.max_value = CoolDown_A_1_Max
func _physics_process(delta: float) -> void:
	if cooldown_attack_1 > 0.0:
		cooldown_attack_1 -= delta
		links_texture_progress_bar_3.value = CoolDown_A_1_Max - cooldown_attack_1
	if cooldown_attack_2 > 0.0:
		cooldown_attack_2 -= delta
		oben_texture_progress_bar.value = CoolDown_A_2_Max - cooldown_attack_2
	if cooldown_attack_3 > 0.0:
		cooldown_attack_3 -= delta
		rechts_texture_progress_bar_4.value = CoolDown_A_2_Max - cooldown_attack_3
	if cooldown_attack_4 > 0.0:
		cooldown_attack_4 -= delta
		unten_texture_progress_bar_2.value = CoolDown_A_3_Max - cooldown_attack_4
		
	timer_label.text = "%d" % ceil(timer.time_left)
	
	if Input.is_action_just_pressed("Count_Attack_1"):
		if cooldown_attack_1 <= 0.0:
			gravity_on = false
			shoot(Vector2.LEFT,1, false)
			cooldown_attack_1 = CoolDown_A_1_Max
		#timer.start(timer.time_left - 1.0)
	elif Input.is_action_just_pressed("Count_Attack_2"):
		if cooldown_attack_2 <= 0.0:
			var richtung_links_oben = Vector2(-1, -1).normalized()
			gravity_on = true
			shoot(richtung_links_oben,1, false)
			timer.reduce_time(2.0)
			cooldown_attack_2 = CoolDown_A_2_Max
	elif Input.is_action_just_pressed("Count_Attack_3"):
		if cooldown_attack_3 <= 0.0:
			var richtung_links_oben = Vector2(-1, -1).normalized()
			gravity_on = true
			shoot(richtung_links_oben,3, false)
			timer.reduce_time(6.0)
			cooldown_attack_3 = CoolDown_A_3_Max
	elif Input.is_action_just_pressed("Count_Attack_4"):
		if cooldown_attack_4 <= 0.0:
			gravity_on = false
			timer.reduce_time(4.0)
			shoot(Vector2.LEFT,1, true)
			cooldown_attack_3 = CoolDown_A_3_Max
	if timer.time_left > 300:
		get_tree().paused = true

func shoot(direction: Vector2, count: int, should_rotate: bool):
	if count == 1:
		var stone = DAMAGE_OBJECT.instantiate()
		stone.global_position = spawn_point_rocks.global_position
		stone.set_direction(direction)
		stone.apply_gravity = gravity_on
		get_parent().add_child(stone)
		if should_rotate == true:
			stone.play_bounce()
			
	elif count == 3:
		var stone1 = DAMAGE_OBJECT.instantiate()
		stone1.scale = Vector2(0.3,0.3)
		stone1.global_position = spawn_point_rocks.global_position
		stone1.set_direction(Vector2(-randf_range(0.5, 1.0),-randf_range(0.5, 1.0)))		
		
		stone1.apply_gravity = gravity_on
		get_parent().add_child(stone1)
		
		var stone2 = DAMAGE_OBJECT.instantiate()
		stone2.scale = Vector2(0.3,0.3)
		stone2.global_position = spawn_point_rocks.global_position
		stone2.set_direction(Vector2(-randf_range(0.5, 1.0),-randf_range(0.5, 1.0)))		
		stone2.apply_gravity = gravity_on
		get_parent().add_child(stone2)
		
		var stone3 = DAMAGE_OBJECT.instantiate()
		stone3.scale = Vector2(0.3,0.3)
		stone3.global_position = spawn_point_rocks.global_position
		stone3.set_direction(Vector2(-randf_range(0.5, 1.0),-randf_range(0.5, 1.0)))		
		stone3.apply_gravity = gravity_on
		get_parent().add_child(stone3)
		
