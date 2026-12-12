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

@export var Charscr : CharacterBody2D
@export var history_key: String

@onready var GhostInstance = preload("res://GhostNode.tscn")

var Events : Array
var ticks_zero: int = 0

var PositionStart : Vector2

func _ready() -> void:
	PositionStart = global_position
	EventHistory.data[history_key] = []
	Events = EventHistory.data[history_key]
	ticks_zero = Time.get_ticks_msec()
	
	if PlayerNumber == 0:
		set_player_1.emit()
	else:
		set_player_2.emit()
		


func _physics_process(delta: float) -> void:
	var player : String
	if PlayerNumber == 1:
		player = "p2"
	else:
		player = "p1"
	
	var t_off = Time.get_ticks_msec()-ticks_zero
		
	
	if Input.is_action_just_pressed("debug_spw_ght"):
		print("a")
		var ghostt : Scawwy = GhostInstance.instantiate()
		ghostt.global_position = PositionStart
		ghostt.Events = Events
		ghostt.PlayerNumber = PlayerNumber
		add_sibling(ghostt)
		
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
					EventSignalType.KeyType.jump,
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
