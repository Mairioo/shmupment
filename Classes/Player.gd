class_name Player extends CharacterBody2D

@export var Sprite: AnimatedSprite2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
@export var Gravity: Vector2 = Vector2(0, 980)

enum STATES { IDLE, RUN, JUMP, SPRINT, FALL, SKID, DASH, REEL}
var Current_State = STATES.IDLE

func _physics_process(delta: float) -> void:
	if Input.is_action_just_released("Shoot") and not is_on_floor():
		_enter_state(STATES.REEL)

	if not is_on_floor():
		if Current_State != STATES.DASH:
			_enter_state(STATES.JUMP)
		velocity += Gravity * delta


	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if Current_State == STATES.JUMP or Current_State or is_on_floor():
		rotation = move_toward(rotation, 0, delta)

	
	
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, SPEED/30)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED/20)

	if is_on_floor() and not direction:
		_enter_state(STATES.IDLE)
	if is_on_floor() and direction:
		if (direction == -1 and velocity.x > 0) or (direction == 1 and velocity.x < 0):
			_enter_state(STATES.SKID)
		else:
			if abs(velocity.x) <= SPEED:
				_enter_state(STATES.RUN)
			else:
				_enter_state(STATES.SPRINT)
	
	if direction == 1:
		Sprite.flip_h = false
	elif direction == -1:
		Sprite.flip_h = true
	move_and_slide()


func _enter_state(statename: STATES):
	#if Current_State == statename: return
	Current_State = statename
	match statename:
		STATES.IDLE:
			Sprite.play("IDLE")
		STATES.JUMP:
			animate_jump()
		STATES.FALL:
			animate_jump()
		STATES.RUN:
			Sprite.play("RUN")
		STATES.SPRINT:
			Sprite.play("SPRINT")
		STATES.SKID:
			Sprite.play("SKID")
		STATES.DASH:
			rotation = velocity.angle()
			Sprite.play("DASH")
			await Sprite.animation_finished
			_enter_state(STATES.JUMP)
			rotation = 0
		STATES.REEL:
			print("REEL")
			Sprite.play("REEL")

func animate_jump():
	if velocity.y >= 0:
		Sprite.animation = "FALL"
	else:
		Sprite.animation = "RISE"
