class_name CharacterScript
extends CharacterBody2D

signal shoot_gun

const SPEED = 600.0
const JUMP_VELOCITY = -600.0
const CLIMBSPEED = -200
const WALLSLIDESPEED = 100
const ACCELERATION = SPEED / 5
const DECELERATION = SPEED / 10

var PlayerNumber : int = 0

@onready var COYOTE_TIMER : Timer = $coyote_timer
@onready var CELLING_TIMER : Timer = $ghost_timer

@onready var jump_sound : AudioStreamPlayer2D = $jumpPlayer
@onready var shroud_sound : AudioStreamPlayer2D = $shroudPlayer


@onready var SPRITE : AnimatedSprite2D = $Node2D/AnimatedSprite2D
@onready var INDICATOR_SPRITE : Sprite2D = $Stupidahhcube
@onready var AnimMach : AnimationTree = $AnimationTree
@onready var AnimState : AnimationNodeStateMachinePlayback = $AnimationTree["parameters/playback"]

var DIRECTION : Vector2 = Vector2(1,0)

var DO_JUMP : bool = false
var MOVE_LEFT = false
var MOVE_RIGHT = false
var CAN_DJUMP = false
var CLIMBING = false

var FLOORED = false


var IS_CLIMBING_CELLING = false
var CAN_CLIMB_CELLING = true

var Id: int = 0

@onready var GunsNode = $Guns
@onready var HatSprites : FunnyHat = $funnyhat

func reset_hat() -> void:
	HatSprites.random_hat()

func _ready():
	Id = Time.get_ticks_msec() + randi_range(-10000,10000000)
	set_collision_layer_value(1,false)
	set_collision_mask_value(1,true)
	set_collision_mask_value(2,false)
	set_collision_mask_value(3,false)
	
	update_guns()
	
@onready var ShittyAssGun : PackedScene = load("res://guns/ShaiseGun.tscn")

@export var MaxGuns : int = 1
func add_gun(gun : PackedScene) -> void:
	for guns in GunsNode.get_children():
		guns.queue_free()
	GunsNode.add_child(gun.instantiate())
	update_guns()
	
func reset_guns() -> void:
	for gun in GunsNode.get_children():
		gun.queue_free()
	GunsNode.add_child(ShittyAssGun.instantiate())
	update_guns()
func update_guns() -> void:
	for gun in GunsNode.get_children():
		var gun_node : GunnScript = gun
		if not shoot_gun.is_connected(gun_node._on_shoot):
			shoot_gun.connect(gun_node._on_shoot)

func _physics_process(delta: float) -> void:
	
	HatSprites.sprite.flip_h = SPRITE.flip_h
	
	SPRITE.flip_h = DIRECTION.x < 0.01
	if is_on_wall_only():
		SPRITE.flip_h = !SPRITE.flip_h
		
	AnimMach["parameters/conditions/cell"] = IS_CLIMBING_CELLING
	AnimMach["parameters/conditions/ncell"] = !IS_CLIMBING_CELLING
	
	AnimMach["parameters/conditions/jump"] = DO_JUMP
	AnimMach["parameters/conditions/wall"] = is_on_wall()
	AnimMach["parameters/conditions/notwall"] = !is_on_wall()
	AnimMach["parameters/conditions/ground"] = is_on_floor()
	AnimMach["parameters/conditions/notground"] = !is_on_floor()
	
	if abs(velocity.x) > 0.01 and is_on_floor():
		AnimMach["parameters/conditions/run"] = true
		AnimMach["parameters/conditions/notrun"] = false
	else:
		AnimMach["parameters/conditions/run"] = false
		AnimMach["parameters/conditions/notrun"] = true
	
	if is_on_floor():
		COYOTE_TIMER.stop();
		FLOORED = true
	elif FLOORED and COYOTE_TIMER.is_stopped():
		COYOTE_TIMER.start()
	
	if is_on_ceiling_only() and CAN_CLIMB_CELLING and CLIMBING:
		IS_CLIMBING_CELLING = true
	else:
		IS_CLIMBING_CELLING = false
	
	if is_on_floor():
		CAN_DJUMP = true
		CAN_CLIMB_CELLING = true
		velocity.y = min(velocity.y,0)
	else:
		if IS_CLIMBING_CELLING:
			if CELLING_TIMER.is_stopped():
				CELLING_TIMER.start()
			velocity.y = -100
		else:
			velocity += get_gravity() * delta
			if is_on_wall():
				velocity.y = min(velocity.y, WALLSLIDESPEED)
		
	if is_on_wall() and CLIMBING:
		velocity.y = CLIMBSPEED
	
	velocity.x = move_toward(velocity.x, 0, DECELERATION)
	if MOVE_RIGHT:
		DIRECTION.x = 1
		velocity.x = move_toward(velocity.x, max(velocity.x, SPEED), ACCELERATION)
	if MOVE_LEFT:
		DIRECTION.x = -1
		velocity.x = move_toward(velocity.x, min(velocity.y, -SPEED), ACCELERATION)
	
	if DO_JUMP:
		if FLOORED or is_on_wall() or CAN_DJUMP:
			jump_sound.play()
			velocity.y = JUMP_VELOCITY	
			if FLOORED:
				FLOORED = false
			else:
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


func _on_celling_timer_timeout() -> void:
	CAN_CLIMB_CELLING = false

func _on_shoot_gun() -> void:
	shoot_gun.emit()
	
func _on_set_player_1() -> void:
	PlayerNumber = 0
	SPRITE.material.set_shader_parameter("RED",0);
	SPRITE.material.set_shader_parameter("BLUE",1);
	SPRITE.modulate = Color(0.47,1,0.85, 1.0)
	set_collision_layer_value(1,false)
	set_collision_layer_value(2,true)
	set_collision_layer_value(3,false)
	set_collision_layer_value(4,false)
	
	set_collision_mask_value(1,true)
	set_collision_mask_value(2,false)
	set_collision_mask_value(3,false)
	set_collision_mask_value(4,false)
	
func _on_set_player_2() -> void:
	PlayerNumber = 1
	SPRITE.material.set_shader_parameter("RED",1);
	SPRITE.material.set_shader_parameter("BLUE",0);
	SPRITE.modulate = Color(0.8,0.2,0.1, 1.0)
	set_collision_layer_value(1,false)
	set_collision_layer_value(2,false)
	set_collision_layer_value(3,true)
	set_collision_layer_value(4,false)
	
	set_collision_mask_value(1,true)
	set_collision_mask_value(2,false)
	set_collision_mask_value(3,false)
	set_collision_mask_value(4,false)

	
func _on_set_ghost() -> void:
	SPRITE.material.set_shader_parameter("GHOST",true);
	jump_sound.volume_linear = 0.05
	shroud_sound.volume_linear = 0.3
	PlayerNumber = 2
	print("scawwy")
	SPRITE.modulate = SPRITE.modulate.lightened(0.2)
	set_collision_layer_value(1,false)
	set_collision_layer_value(2,false)
	set_collision_layer_value(3,false)
	set_collision_layer_value(4,true)
	
	set_collision_mask_value(1,true)
	set_collision_mask_value(2,false)
	set_collision_mask_value(3,false)
	set_collision_mask_value(4,false)

signal DamageSignal
signal ShroudSignal

@onready var teleport_out_effect : PackedScene = load("res://guns/teleport_out_effect.tscn")

func teleport_to_position(pos : Vector2) -> void:
	var effect : Node2D = teleport_out_effect.instantiate()
	effect.global_position = global_position
	add_sibling(effect)
	global_position = pos
	effect = teleport_out_effect.instantiate()
	effect.global_position = global_position
	add_sibling(effect)

func _on_shroud() -> void:
	ShroudSignal.emit()
	shroud_sound.play()

var DamagedByPlayer : int = -1

@onready var DamageP1 : PackedScene = load("res://guns/damagp1.tscn")
@onready var DamageP2 : PackedScene = load("res://guns/damagp2.tscn")

func damage(ByPlayerNumber : int) -> void:
	if PlayerNumber == 0:
		var damag : Node2D = DamageP1.instantiate()
		damag.global_position = global_position
		get_parent().add_sibling(damag)
	elif PlayerNumber == 1:
		var damag : Node2D = DamageP2.instantiate()
		damag.global_position = global_position
		get_parent().add_sibling(damag)
	DamagedByPlayer = ByPlayerNumber
	DamageSignal.emit()
	
