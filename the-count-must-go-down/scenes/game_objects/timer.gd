extends Timer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var time_bar : ProgressBar
func reduce_time(seconds: float):
	if wait_time > seconds and !self.is_stopped():
		self.stop()
		self.wait_time -= seconds
		self.start()
		animation_player.play("reduceTime")		
	else:
		self.stop()
		emit_signal("timeout")	


func add_time(seconds: float):
	self.stop()
	self.wait_time += seconds
	self.start()
	animation_player.play("addTime")

func _on_mob_has_attacked() -> void:
	add_time(GameManager.Cost_Pitchfolk)
