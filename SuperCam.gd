extends Camera2D

@onready var Character = get_parent() as Player

# Probably change this to a tween later so it's smoother
func _process(_delta: float) -> void:
	pass
	#offset = offset.move_toward(Vector2(150 * Character.velocity.normalized().x, 150 * Character.velocity.normalized().y), 2)
	
