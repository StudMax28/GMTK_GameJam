extends Node2D

var parent_node
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	parent_node = get_parent();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if parent_node is CharacterBody2D:
		self.visible = parent_node.is_on_floor()
