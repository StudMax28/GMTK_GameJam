extends Node2D
@onready var count: PanelContainer = $CanvasLayer/Count
@onready var mob: PanelContainer = $CanvasLayer/Mob

func _ready() -> void:

	if GameManager.count_won == true:
		count.show()
		mob.hide()
	else:
		count.hide()
		mob.show()
