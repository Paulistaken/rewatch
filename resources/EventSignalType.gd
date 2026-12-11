class_name EventSignalType

extends Resource

enum EventType {KeyEventPressed, KeyEventReleased}

enum KeyType {left, right, jump, climb}

@export var Type : EventType

@export var KeyCode : KeyType

@export var EventTime : int
