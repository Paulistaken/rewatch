extends Node

var data: Dictionary[String,Array] = {
	"p1_replay": [
		EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.right,
				0
		),
		EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.right,
				2000
		),
		EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.left,
				2000
		),
		EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.left,
				4000
		),
	],
	"p2_replay": [
		EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.right,
				0
		),
		EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.right,
				2000
		),
		EventSignalType.new(
				EventSignalType.EventType.KeyEventPressed,
				EventSignalType.KeyType.left,
				2000
		),
		EventSignalType.new(
				EventSignalType.EventType.KeyEventReleased,
				EventSignalType.KeyType.left,
				4000
		),
	]
}
