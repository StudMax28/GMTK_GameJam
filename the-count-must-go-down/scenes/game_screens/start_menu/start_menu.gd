extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	get_tree().change_scene_to_packed(load("uid://dhffa6p4hbsox"))


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://scenes/game_screens/credits/credits.tscn"))


func _on_how_to_play_pressed() -> void:
	get_tree().change_scene_to_packed(preload("uid://c8wqaj2kr6j7o"))
	pass # Replace with function body.


func _on_controls_pressed() -> void:
	get_tree().change_scene_to_packed(preload("uid://c3gtswc7w33s1"))
	pass # Replace with function body.
