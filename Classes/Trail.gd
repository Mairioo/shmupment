extends Line2D
class_name Trail

@export var Anchor: Player

@export var Length: int = 5

@export var Gravity: Vector2 = Vector2(0, 600)

@export var Wind: Vector2


var pos: PackedVector2Array
var prev_pos: PackedVector2Array

func _ready() -> void:
	top_level = true
	clear_points()
	pos.resize(Length)
	prev_pos.resize(Length)
	
	var start := Anchor.global_position if Anchor else global_position
	for i in Length:
		var p := start + Vector2(0, i * 50)
		pos[i] = p
		prev_pos[i] = p
		add_point(p)


func _process(delta: float) -> void:
	
	if not Anchor:
		return
	
	pos[0] = Anchor.global_position
	prev_pos[0] = pos[0]
	
	var accel := Gravity + Wind
	for i in range(1, Length):
		var vel := (pos[i] - prev_pos[i]) * 0.89 # number is how much it descreases and settles and stuff
		prev_pos[i] = pos[i]
		pos[i] += vel + accel * delta * delta

	for _iter in 8:
		pos[0] = Anchor.global_position
		for i in range(Length - 1):
			var delta_vec := pos[i + 1] - pos[i]
			var dist := delta_vec.length()
			if dist == 0.0:
				continue
			var diff := (dist - 10) / dist
			
			if i == 0:
				pos[i + 1] -= delta_vec * diff
			else:
				var offset := delta_vec * (diff * 0.5)
				pos[i] += offset
				pos[i + 1] -= offset


	points = pos
