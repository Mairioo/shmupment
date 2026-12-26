class_name Transitioner extends Area2D 


# TODO here
#maybe change this system idk if it's good
#find a away to reference the player and spawn them
# change color


@export var Exit_Path: PackedScene
@export var ID: int = 1 # the id to reference when spawing the player
@export var ExitID: int = 1 # the id to spawn the player at when loading the new scene
@export var ExitPos: Vector2 = global_position # the position to spawn the player at

func _ready() -> void:
	self.add_to_group("SceneTransitionArea", true)
	set_collision_mask_value(1, false)
	set_collision_mask_value(3, true)
	


func _on_body_entered(_body: Node2D) -> void:
	TransitionAnim.Animate(Exit_Path, Color(0.18, 0.0, 0.788, 1.0), ExitID)
	Global.SpawnpointID = ExitID
