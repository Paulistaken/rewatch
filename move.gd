extends CharacterBody2D


const SPEED = 600.0
const JUMP_VELOCITY = -450.0
const CLIMBSPEED = -200
const ACCELERATION = SPEED / 5
const DECELERATION = SPEED / 10

@export var COYOTE_TIMER : Timer

var DO_JUMP = false
var MOVE_LEFT = false
var MOVE_RIGHT = false
var CAN_DJUMP = false
var CLIMBING = false

var FLOORED = false

func _physics_process(delta: float) -> void:
	if is_on_floor():
		COYOTE_TIMER.stop();
		FLOORED = true
	elif FLOORED and COYOTE_TIMER.is_stopped():
		COYOTE_TIMER.start()
		
	if not FLOORED:
		if is_on_wall() and velocity.y >= 0:
			if CLIMBING:
				pass
			elif velocity.y >= 0:
				velocity += get_gravity() / 50 * delta
		else:
			velocity += get_gravity() * delta
	else:
		CAN_DJUMP = true
		velocity.y = max(velocity.y,0)
		
	if is_on_wall() and CLIMBING:
		velocity.y = CLIMBSPEED
	
	velocity.x = move_toward(velocity.x, 0, DECELERATION)
	if MOVE_RIGHT:
		velocity.x = move_toward(velocity.x, max(velocity.x, SPEED), ACCELERATION)
	if MOVE_LEFT:
		velocity.x = move_toward(velocity.x, min(velocity.y, -SPEED), ACCELERATION)
	
	if DO_JUMP:
		if FLOORED or is_on_wall():
			velocity.y = JUMP_VELOCITY	
			FLOORED = false
		elif CAN_DJUMP:
			velocity.y = JUMP_VELOCITY
			CAN_DJUMP = false
		if is_on_wall():
			velocity -= JUMP_VELOCITY * get_wall_normal();
			
		DO_JUMP = false
		
	

	move_and_slide()


func _on_character_jump() -> void:
	DO_JUMP = true

func _on_character_move_left() -> void:
	MOVE_LEFT = true


func _on_character_move_right() -> void:
	MOVE_RIGHT = true


func _on_character_climb() -> void:
	CLIMBING = true


func _on_character_move_left_end() -> void:
	MOVE_LEFT = false


func _on_character_move_right_end() -> void:
	MOVE_RIGHT = false


func _on_character_climb_end() -> void:
	CLIMBING = false


func _on_coyote_timer_timeout() -> void:
	FLOORED = is_on_floor()
