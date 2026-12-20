extends Camera2D

@onready var Character = get_parent() as Player
@onready var player = $"."
var tweening = true



@export var decay = 0.8
@export var max_offset = Vector2(100, 75)
@export var max_roll = 0.1


var trauma = 0.0
var trauma_power = 2

# Probably change this to a tween later so it's smoother
func _process(delta: float) -> void:
	if tweening == false:
		var tween = create_tween()
		tween.tween_property(self,"position",player.position,3).set_trans(Tween.TRANS_BACK)
		tweening = true
		await tween.finished
	#offset = offset.move_toward(Vector2(150 * Character.velocity.normalized().x, 150 * Character.velocity.normalized().y), 2)
	if trauma:
		trauma = max(trauma - decay * delta, 0)
		shake()

func _ready():
	randomize()

func add_trauma(amount):
	trauma = min(trauma + amount, 1.0)
	
	
	
	
func shake():
	var amount = pow(trauma, trauma_power)
	rotation = max_roll * amount * randf_range(-1, 1)
	offset.x = max_offset.x * amount * randf_range(-1, 1)
	offset.y = max_offset.y * amount * randf_range(-1, 1)
