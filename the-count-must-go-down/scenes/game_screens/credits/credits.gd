extends Node2D

@onready var back_button: Button = $CanvasLayer/VBoxContainer/Back


func _ready() -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://scenes/game_screens/start_menu/start_menu.tscn"))
