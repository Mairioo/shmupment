class_name Player extends CharacterBody2D

@export var Sprite: AnimatedSprite2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
@export var Gravity: Vector2 = Vector2(0, 980)

@export var camera: Camera2D

enum STATES { IDLE, RUN, JUMP, SPRINT, FALL, SKID, DASH, REEL}
var Current_State = STATES.IDLE

func _physics_process(delta: float) -> void:
	$Label.text = STATES.find_key(Current_State)
	
	

	if not is_on_floor():
		if Current_State != STATES.DASH and Current_State != STATES.REEL:
			if velocity.y < 0:
				_enter_state(STATES.JUMP)
				if Input.is_action_just_released("Jump"):
					velocity.y /= 3
			else:
				_enter_state(STATES.FALL)
		velocity += Gravity * delta
		
	
	if is_on_floor():
		var normal = get_floor_normal()
		var target_angle = normal.angle() + PI/2
		Sprite.rotation = lerp_angle(Sprite.rotation, target_angle, 0.2)
	elif Current_State != 6:
		Sprite.rotation = lerp_angle(Sprite.rotation, 0, 0.1)


	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var direction := Input.get_axis("ui_left", "ui_right")
	

	
	
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, SPEED/30)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED/20)

	if is_on_floor() and not direction and Current_State != STATES.REEL:
		_enter_state(STATES.IDLE)
	if is_on_floor() and direction and Current_State != STATES.REEL:
		# dont uncomment unless you hate having hearing
		#play_sound("res://sfx/walk sfx.mp3",-7.0)
		if (direction == -1 and velocity.x > 0) or (direction == 1 and velocity.x < 0):
			_enter_state(STATES.SKID)
		else:
			if abs(velocity.x) <= SPEED:
				if Current_State != 1:
					_enter_state(STATES.RUN)
			else:
				_enter_state(STATES.SPRINT)
	
	if Current_State != STATES.DASH and Current_State != STATES.REEL:
		Sprite.flip_v = false
		if direction == 1:
			Sprite.flip_h = false
		elif direction == -1:
			Sprite.flip_h = true
	elif Current_State == STATES.DASH or Current_State == STATES.REEL:
		Sprite.flip_h = false
		if velocity.x < 0:
			Sprite.flip_v = true
		else:
			Sprite.flip_v = false
	move_and_slide()

func play_sound(sound:String,volume:float):
	var sfx = AudioStreamPlayer.new()
	if not sfx.playing:
		var stream = load(sound)
		sfx.set_stream(stream)
		sfx.volume_db = volume
		add_child(sfx)
		sfx.play()
		
		
# the main goal of this one is to only run ONCE when you enter the state
# the animations loop or trigger another state when they're finished so everything loops nicely
# so using an if that's designed to loop kinda breaks everything
# also i'd use match over an elif chain, just because it's nicer to read and has more options for edge cases
func _enter_state(statename: STATES):
	if Current_State == statename: return # we also need this line so that if you switch to a state you're already in, it doesn't reset the animation
	Current_State = statename
	# this for loop shi has the POTENTIAL to be cleaner... 
	#why the hell do we have STARTRUN btw if we just merge that into the normal run animation we'll be golden...
	# oh yeah and its kinda broken lol sowwie
	
	#for state in STATES.values():
	#	if state == statename:
	#		Current_State = state
	#		if state == STATES.RUN:
	#			Sprite.play("STARTRUN")
	#			await Sprite.animation_finished
	#			Sprite.play("RUN")
	#		elif state == STATES.DASH:
	#			Sprite.rotation = velocity.angle()
	#			Sprite.play("DASH")
	#			await Sprite.animation_finished
	#			Sprite.flip_v = false
	#			_enter_state(STATES.JUMP)
	#		elif state == STATES.REEL:
	#			Sprite.rotation = velocity.angle()
	#			Sprite.play("REEL")
	#			await Sprite.animation_finished
	#			_enter_state(STATES.JUMP)
	#		elif state == STATES.FALL or STATES.JUMP:
	#			animate_jump()
	#		else:
	#			Sprite.play(state)
				
	match statename:
		STATES.IDLE:
			Sprite.play("IDLE")
		STATES.JUMP:
			animate_jump()
		STATES.FALL:
			animate_jump()
		STATES.RUN:
			Sprite.play("STARTRUN")
			await Sprite.animation_finished
			Sprite.play("RUN")
		STATES.SPRINT:
			Sprite.play("SPRINT")
		STATES.SKID:
			Sprite.play("SKID")
		STATES.DASH:
			Sprite.rotation = velocity.angle()
			Sprite.play("DASH")
			await Sprite.animation_finished
			Sprite.flip_v = false
			_enter_state(STATES.JUMP)
		STATES.REEL:
			Sprite.rotation = velocity.angle()
			Sprite.play("REEL")
			await Sprite.animation_finished
			_enter_state(STATES.JUMP)

func animate_jump():
	if velocity.y >= 0:
		Sprite.animation = "FALL"
	else:
		Sprite.animation = "RISE"
