extends Camera2D

@onready var Character = get_parent() as Player
@onready var player = $"."
var tweening = false
# Probably change this to a tween later so it's smoother
func _process(_delta: float) -> void:
	if tweening == false:
		var tween = create_tween()
		tween.tween_property(self,"position",player.position,3).set_trans(Tween.TRANS_BACK)
		tweening = true
		await tween.finished
	#offset = offset.move_toward(Vector2(150 * Character.velocity.normalized().x, 150 * Character.velocity.normalized().y), 2)
	
