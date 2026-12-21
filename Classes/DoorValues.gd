class_name Transitioner extends Area2D 

@export var Exit_Path: PackedScene

func _ready() -> void:
	set_collision_mask_value(1, false)
	set_collision_mask_value(3, true)
	


func _on_body_entered(_body: Node2D) -> void:
	TransitionAnim.Animate(Exit_Path, Color(0.18, 0.0, 0.788, 1.0))
