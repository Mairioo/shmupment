extends Area2D
# this is shit but for now 1=normal 2=stronger ig idk
@export var type:int
@export var health:int
@export var damage:int
@export var target:CharacterBody2D
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#position = move_toward(position, target.global_position, delta)
