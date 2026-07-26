extends CanvasLayer


func _on_button_button_down() -> void:
	get_tree().reload_current_scene()


func _on_button_2_button_down() -> void:
	get_tree().change_scene_to_file("res://scenes/game_screens/start_menu/start_menu.tscn")


func _on_m_button_button_down() -> void:
	get_tree().reload_current_scene()


func _on_m_button_2_button_down() -> void:
	get_tree().change_scene_to_file("res://scenes/game_screens/start_menu/start_menu.tscn")
