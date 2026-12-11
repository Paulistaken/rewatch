extends Node
class_name PlayerEvent

var value: String
var time: float
var pressed: bool


func _init(value: String, time: float, pressed: bool) -> void:
	self.value = value
	self.pressed = pressed
	self.time = time
