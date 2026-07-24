extends Node2D

# MusicManager autoload is already playing count_ragtime_loop globally.
# Use these helpers from anywhere:
#   MusicManager.stop()
#   MusicManager.play()
#   MusicManager.volume_db = -6.0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mob_has_died() -> void:
	print("mob dead")
