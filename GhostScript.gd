class_name Scawwy
extends Node2D

signal jump
signal shoot
signal move_left
signal move_left_end
signal move_right
signal move_right_end
signal climb
signal climb_end

signal set_player_1
signal set_player_2

@export var PlayerNumber = 0
var Events : Array
@export var notippped = 2

var ticks_zero: int = 0
var event_index: int = 0;
@export var history_key: String

@onready var Charscr : CharacterScript = get_node("CharacterBody2D")

var start_pos : Vector2 = Vector2(0,0)

func _do_init(StartPos : Vector2 ,PlayerNumber : int, Events : Array, HistoryKey : String) -> void:
	self.PlayerNumber = PlayerNumber
	self.Events = Events
	self.history_key = HistoryKey
	self.start_pos = StartPos
	global_position = StartPos
	ticks_zero = Time.get_ticks_msec()
	event_index = 0
	
signal ShroudSignal

func _do_reset() -> void:
	ShroudSignal.emit()
	ticks_zero = Time.get_ticks_msec()
	Charscr.global_position = self.start_pos
	event_index = 0

func _ready() -> void:
	ticks_zero = Time.get_ticks_msec()
	if PlayerNumber == 0:
		set_player_1.emit()
	else:
		set_player_2.emit()

func _process(delta: float) -> void:
	if Events.size() == 0:
		return
	if event_index >= Events.size():
		_do_reset()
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
			if Events[event_index].KeyCode == EventSignalType.KeyType.shoot:
				shoot.emit()
		if Events[event_index].Type == EventSignalType.EventType.KeyEventReleased:
			if Events[event_index].KeyCode == EventSignalType.KeyType.left:
				move_left_end.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.right:
				move_right_end.emit()
			if Events[event_index].KeyCode == EventSignalType.KeyType.climb:
				climb_end.emit()
		event_index = event_index + 1


func _on_character_damage_signal() -> void:
	_do_reset()
