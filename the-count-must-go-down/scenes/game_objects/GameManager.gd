extends Node

const CoolDown_A_1_Max = 2.0
const CoolDown_A_2_Max = 2.0
const CoolDown_A_3_Max = 3.0
const CoolDown_A_4_Max = 4.0

const Cost_A_1 = 1.1
const Cost_A_2 = 3.0
const Cost_A_3 = 7.0
const Cost_A_4 = 5.0
const Cost_Pitchfolk = 7.0

const count_max_A_4 = 5

const start_time = 180.0
const max_time = 180.0
var count_won = false

func count_win() -> void:
	#await get_tree().create_timer(1.5).timeout
	#get_tree().paused = true
	#count_won = true
	var count = get_tree().get_first_node_in_group("Count")
	if count != null:
		count.won()
	var mob = get_tree().get_first_node_in_group("Mob")
	mob.queue_free()
	var ui = get_tree().get_first_node_in_group("UI")
	ui.hide()
	var won = get_tree().get_first_node_in_group("Count_won")
	won.show()
	#await get_tree().change_scene_to_file("res://scenes/test/Winning_Losing_Screen.tscn")
	
func mob_win() -> void:
	#get_tree().paused = true
	var count = get_tree().get_first_node_in_group("Count")
	count.queue_free()
	var mob = get_tree().get_first_node_in_group("Mob")
	if mob != null:
		mob.won()
	var ui = get_tree().get_first_node_in_group("UI")
	ui.hide()
	var won = get_tree().get_first_node_in_group("Mob_won")
	won.show()
