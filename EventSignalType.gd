class_name EventSignalType

extends Resource

enum EventType {KeyEventPressed, KeyEventReleased}
enum KeyType {left, right, jump, climb, shoot}

@export var Type : EventType
@export var KeyCode : KeyType
@export var EventTime : int

func _init(type: EventType, keycode: KeyType, eventtime: int):
	self.Type = type
	self.KeyCode = keycode
	self.EventTime = eventtime
