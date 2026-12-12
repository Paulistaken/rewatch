extends Node2D


var OscilateSpeed : float = 0
var posy0 : float = 0
var OscilateAmout : float = 10

func _ready() -> void:
	posy0 = global_position.y
	OscilateSpeed = randf_range(-5,5)
	OscilateAmout = randf_range(5,15)
	pass

func _process(delta: float) -> void:
	var time_msec : float = Time.get_ticks_msec()
	global_position.y = posy0 + cos( (time_msec / 100.0 / (2.0 * PI)) * OscilateSpeed) * OscilateAmout
