extends Timer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@export var time_bar : ProgressBar
func reduce_time(seconds: float):
	if time_left > seconds and !self.is_stopped():
		self.start(self.time_left - seconds)
		animation_player.play("reduceTime")		


func add_time(seconds: float):
	print(time_left)
	self.start(min(self.time_left + seconds, GameManager.max_time))
	print(time_left)
	animation_player.play("addTime")

func _on_mob_has_attacked() -> void:
	#if self.time_left + GameManager.Cost_Pitchfolk < GameManager.max_time:
	add_time(GameManager.Cost_Pitchfolk)
