extends Node2D

@onready var start: Button = $CanvasLayer/VBoxContainer/Start
@onready var controls: Button = $CanvasLayer/VBoxContainer/Controls
@onready var credits: Button = $CanvasLayer/VBoxContainer/Credits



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
