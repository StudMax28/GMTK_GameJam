extends Node
@onready var timer_label: RichTextLabel = $"../CanvasLayer/MarginContainer/MarginContainer/Timer_Label"

const DAMAGE_OBJECT = preload("uid://bt37x0j3i2ab4")

@onready var timer: Timer = $"../Timer"
@onready var spawn_point_rocks: Node2D = $SpawnPointRocks
var gravity_on := false

func _ready() -> void:
	timer.set_wait_time(180.0)
		
func _physics_process(delta: float) -> void:
	timer_label.text = "%d" % ceil(timer.time_left)
	
	if Input.is_action_just_pressed("Count_Attack_1"):
		gravity_on = false
		shoot(Vector2.LEFT,1, false)
		#timer.start(timer.time_left - 1.0)
	elif Input.is_action_just_pressed("Count_Attack_2"):
		var richtung_links_oben = Vector2(-1, -1).normalized()
		gravity_on = true
		shoot(richtung_links_oben,1, false)
		timer.start(timer.time_left - 2.0)
	elif Input.is_action_just_pressed("Count_Attack_3"):
		var richtung_links_oben = Vector2(-1, -1).normalized()
		gravity_on = true
		shoot(richtung_links_oben,3, false)
		timer.start(timer.time_left - 6.0)
	elif Input.is_action_just_pressed("Count_Attack_4"):
		gravity_on = false
		timer.start(timer.time_left - 4.0)
		shoot(Vector2.LEFT,1, true)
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
		
