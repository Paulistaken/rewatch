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

@onready var StartResetTimer : Timer = $StartResetTimer

func _do_init(StartPos : Vector2 ,PlayerNumber : int, Events : Array, HistoryKey : String) -> void:
	self.PlayerNumber = PlayerNumber
	self.Events = Events
	self.history_key = HistoryKey
	self.start_pos = StartPos
	ticks_zero = Time.get_ticks_msec()
	event_index = 0
	
signal ShroudSignal

func reset_round() -> void:
	Charscr.HatSprites.random_hat()
	_do_reset()
	StartResetTimer.start()
func _do_reset() -> void:
	Charscr.reset_guns()
	Charscr.DO_JUMP = false
	Charscr.MOVE_LEFT = false
	Charscr.MOVE_RIGHT = false
	Charscr.CLIMBING = false
	Charscr.velocity = Vector2(0,0)
	ShroudSignal.emit()
	Charscr.teleport_to_position(self.start_pos)
	self.ticks_zero = Time.get_ticks_msec()
	self.event_index = 0

func _ready() -> void:
	Charscr.global_position = start_pos
	ticks_zero = Time.get_ticks_msec()
	if PlayerNumber == 0:
		set_player_1.emit()
	else:
		set_player_2.emit()
	_do_reset()
	StartResetTimer.start()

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
		if Events[event_index].Type == EventSignalType.EventType.GunGot:
			Charscr.add_gun(Events[event_index].GunGot)
		event_index = event_index + 1


func _on_character_damage_signal() -> void:
	_do_reset()


func _on_start_reset_timer_timeout() -> void:
	_do_reset()
