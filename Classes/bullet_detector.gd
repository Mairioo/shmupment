extends Area2D

var CoolDown: int = 60


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if CoolDown > 0: CoolDown -= 1
	
	for area in get_overlapping_areas():
		if CoolDown <= 0:
			Engine.time_scale = 0.5
			var a = global_position
			var b = area.global_position
			$LaunchDir.target_position = -(a - b)
		
	if len(get_overlapping_areas()) < 1 or CoolDown > 0:
		Engine.time_scale = 1
