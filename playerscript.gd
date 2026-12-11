extends Node2D

signal jump
signal move_left
signal move_left_end
signal move_right
signal move_right_end
signal climb
signal climb_end

signal set_player_1
signal set_player_2

@export var PlayerNumber = 0

@export var Charscr : CharacterBody2D

var history_key: String
var isreplay: bool

func _ready() -> void:
	if PlayerNumber == 0:
		set_player_1.emit()
	else:
		set_player_2.emit()

func _physics_process(delta: float) -> void:
	var player = "p1"
	if PlayerNumber == 1:
		player = "p2"
	if Input.is_action_just_pressed(player + "jump"):
		jump.emit()
	if Input.is_action_just_pressed(player + "left"):
		move_left.emit()
	if Input.is_action_just_released(player + "left"):
		move_left_end.emit()
	if Input.is_action_just_pressed(player + "right"):
		move_right.emit()
	if Input.is_action_just_released(player + "right"):
		move_right_end.emit()
	if Input.is_action_just_pressed(player + "climb"):
		climb.emit()
	if Input.is_action_just_released(player + "climb"):
		climb_end.emit()
