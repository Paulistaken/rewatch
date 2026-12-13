class_name Player
extends Node2D

signal jump
signal move_left
signal move_left_end
signal move_right
signal move_right_end
signal climb
signal climb_end
signal shoot

signal set_player_1
signal set_player_2

@export var PlayerNumber = 0

@onready var Charscr : CharacterScript = get_node("CharacterBody2D")
@export var history_key: String

@onready var GhostInstance = preload("res://GhostNode.tscn")

var Events : Array
var ticks_zero: int = 0

var PositionStart : Vector2

var damageTaken: int = 0

func _ready() -> void:
	PositionStart = global_position
	
	ticks_zero = Time.get_ticks_msec()
	
	if PlayerNumber == 0:
		set_player_1.emit()
	else:
		set_player_2.emit()
		
func spawn_ghost():
	var ghostt : Scawwy = GhostInstance.instantiate()
	ghostt._do_init(PositionStart,PlayerNumber,Events.duplicate(true),"")
	
	Db.AllGhosts.append(ghostt)
	if len(Db.AllGhosts) > Db.AllGhosts_limit:
		var ghost = Db.AllGhosts.pop_front()
		ghost.queue_free()
	
	add_sibling(ghostt)

func _physics_process(delta: float) -> void:
	var player : String
	if PlayerNumber == 1:
		player = "p2"
	else:
		player = "p1"
	
	var t_off = Time.get_ticks_msec()-ticks_zero
	
	if Input.is_action_just_pressed(player + "jump"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.jump,
				t_off
			)
		)
		jump.emit()
	if Input.is_action_just_pressed(player + "shoot"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.shoot,
				t_off
			)
		)
		shoot.emit()
	if Input.is_action_just_pressed(player + "left"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.left,
				t_off
			)
		)
		move_left.emit()
	if Input.is_action_just_released(player + "left"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.left,
				t_off
			)
		)
		move_left_end.emit()
	if Input.is_action_just_pressed(player + "right"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.right,
				t_off
			)
		)
		move_right.emit()
	if Input.is_action_just_released(player + "right"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.right,
				t_off
			)
		)
		move_right_end.emit()
	if Input.is_action_just_pressed(player + "climb"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.climb,
				t_off
			)
		)
		climb.emit()
	if Input.is_action_just_released(player + "climb"):
		Events.append(
			EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.climb,
				t_off
			)
		)
		climb_end.emit()

signal ShroudSignal

var damaged : bool = false

func get_gun(Gun : PackedScene) -> void:
	Charscr.add_gun(Gun)
	var t_off = Time.get_ticks_msec()-ticks_zero
	Events.append(
			EventSignalType.new(
				EventSignalType.EventType.GunGot,
				EventSignalType.KeyType.climb,
				t_off,
				Gun
			)
		)

func reset_round() -> void:
	Charscr.HatSprites.random_hat()
	Charscr.reset_guns()
	ShroudSignal.emit()
	
	if not damaged or Db.DoAllGhosts:
		spawn_ghost()
	damaged = false
	
	var spawn_points = get_tree().get_nodes_in_group("spawnpoints")
	var rnd = randi_range(0,spawn_points.size()-1)
	self.Charscr.teleport_to_position(spawn_points[rnd].global_position)
	self.PositionStart = spawn_points[rnd].global_position
	self.ticks_zero = Time.get_ticks_msec()
	self.Events.clear()



func _on_character_damage_signal() -> void:
	damageTaken += 1
	damaged = true
	if get_tree() != null:
		get_tree().call_group("shaisss","reset_round")
