extends Node2D

signal jump
signal move_left
signal move_left_end
signal move_right
signal move_right_end
signal climb
signal climb_end

@export var PlayerNumber = 0

var history_key: String
var isreplay: bool

func _physics_process(delta: float) -> void:
	var jumped = (PlayerNumber == 0 and Input.is_action_just_pressed("p1climb")) or (PlayerNumber)
	if Input.is_action_just_pressed("ui_accept"):
		jump.emit()
	if Input.is_action_just_pressed("ui_left"):
		move_left.emit()
	if Input.is_action_just_released("ui_left"):
		move_left_end.emit()
	if Input.is_action_just_pressed("ui_right"):
		move_right.emit()
	if Input.is_action_just_released("ui_right"):
		move_right_end.emit()
	if Input.is_action_just_pressed("ui_up"):
		climb.emit()
	if Input.is_action_just_released("ui_up"):
		climb_end.emit()

dfef _init()
