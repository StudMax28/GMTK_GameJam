extends Node

@onready var timer_label: RichTextLabel = $"../Timer_Label"
const DAMAGE_OBJECT = preload("uid://bt37x0j3i2ab4")

@onready var timer: Timer = $"../Timer"
@onready var spawn_point_rocks: Node2D = $SpawnPointRocks

func _ready() -> void:
	timer.set_wait_time(180.0)
		
func _physics_process(delta: float) -> void:
	timer_label.text = "%d" % ceil(timer.time_left)
	
	if Input.is_action_just_pressed("Count_Attack_1"):
		shoot(Vector2.LEFT)
	elif Input.is_action_just_pressed("Count_Attack_2"):
		pass
	elif Input.is_action_just_pressed("Count_Attack_3"):
		pass
	elif Input.is_action_just_pressed("Count_Attack_4"):
		pass

func shoot(direction: Vector2):
	var stone = DAMAGE_OBJECT.instantiate()
	stone.global_position = spawn_point_rocks.global_position
	stone.set_direction(direction)
	get_parent().add_child(stone)
