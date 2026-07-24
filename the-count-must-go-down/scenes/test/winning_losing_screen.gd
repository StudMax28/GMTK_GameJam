extends Control
@onready var count: PanelContainer = $Count
@onready var mob: PanelContainer = $Mob

func _ready() -> void:

	if GameManager.count_won == true:
		count.show()
		mob.hide()
	else:
		count.hide()
		mob.show()
