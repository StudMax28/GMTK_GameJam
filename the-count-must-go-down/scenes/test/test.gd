extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#MusicManager.volume_db = -30.0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mob_has_died() -> void:
	print("mob dead")
