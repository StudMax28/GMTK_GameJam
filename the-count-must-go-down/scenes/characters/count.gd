extends Node

@onready var timer_label: RichTextLabel = $"../Timer_Label"

@onready var timer: Timer = $"../Timer"

func _ready() -> void:
	timer.set_wait_time(180.0)
		
func _physics_process(delta: float) -> void:
	timer_label.text = "%d" % ceil(timer.time_left)
