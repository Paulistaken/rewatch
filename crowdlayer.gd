extends Node2D


var OscilateSpeed : float = 0
var posy0 : float = 0
var OscilateAmout : float = 10

var OscilateSpeedX : float = 0
var posx0 : float = 0
var OscilateAmoutX : float = 5

func _ready() -> void:
	posy0 = global_position.y
	posx0 = global_position.x
	OscilateSpeed = randf_range(-5,5)
	OscilateAmout = randf_range(5,15)
	OscilateSpeedX = randf_range(-3,3)
	OscilateAmoutX = randf_range(2,8)
	pass

func _process(delta: float) -> void:
	var time_msec : float = Time.get_ticks_msec()
	global_position.y = posy0 + cos( (time_msec / 100.0 / (2.0 * PI)) * OscilateSpeed) * OscilateAmout
	global_position.x = posx0 + sin( (time_msec / 100.0 / (2.0 * PI)) * OscilateSpeedX) * OscilateAmoutX
