class_name EventSignalType

extends Resource

enum EventType {KeyEventPressed, KeyEventReleased, GunGot}
enum KeyType {left, right, jump, climb, shoot}

@export var Type : EventType
@export var KeyCode : KeyType
@export var EventTime : int
@export var GunGot : PackedScene

func _init(type: EventType, keycode: KeyType, eventtime: int, gun_got : PackedScene = null):
	self.Type = type
	self.KeyCode = keycode
	self.EventTime = eventtime
	self.GunGot = gun_got
