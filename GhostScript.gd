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
@export var notippped = 2
@export var Events : Array[EventSignalType]

var ticks_zero = 0

func _ready() -> void:
	ticks_zero = Time.get_ticks_msec()
	if PlayerNumber == 0:
		set_player_1.emit()
	else:
		set_player_2.emit()
		
var event_index = 0;

func _process(delta: float) -> void:
	if Events.size() == 0:
		return
	if event_index >= Events.size():
		event_index = 0
		ticks_zero = Time.get_ticks_msec()
	if Time.get_ticks_msec() - ticks_zero > Events[event_index].EventTime:
		if Events[event_index].Type == EventSignalType.EventType.KeyEventPressed:
			if Events[event_index].KeyCode == EventSignalType.KeyType.left:
				move_left.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.right:
				move_right.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.climb:
				climb.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.jump:
				jump.emit()
		if Events[event_index].Type == EventSignalType.EventType.KeyEventReleased:
			if Events[event_index].KeyCode == EventSignalType.KeyType.left:
				move_left_end.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.right:
				move_right_end.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.climb:
				climb_end.emit()
		event_index = event_index + 1;
	pass
