extends Area2D

var CoolDown: int = 60

@onready var rope = $Rope
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if $"../Bow".rope:
		draw_rope($Reticl.global_position, global_position)
		rope.visible = true
	else:
		draw_rope((rope.points[0] + global_position).move_toward(global_position, 10), global_position)

	if CoolDown > 0: CoolDown -= 1
	
	for area in get_overlapping_areas():
		if CoolDown <= 0:
			if not $"..".is_on_floor():
				Engine.time_scale = 0.5
			var a = global_position
			var b = area.global_position
			$LaunchDir.target_position = -(a - b)
			$Reticl.global_position = $LaunchDir.target_position + global_position
	if len(get_overlapping_areas()) < 1 or CoolDown > 0:
		Engine.time_scale = 1
		if Input.is_action_pressed("Shoot"):
			var a = global_position
			var b = get_global_mouse_position()
			$LaunchDir.target_position = -(a - b)
			$Reticl.global_position = $LaunchDir.target_position + global_position
			

func draw_rope(start_global: Vector2, end_global: Vector2) -> void:
	rope.points = PackedVector2Array([
		rope.to_local(start_global),
		rope.to_local(end_global),
	])
