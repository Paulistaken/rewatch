extends Node2D

@onready var AnimState : AnimationNodeStateMachinePlayback = $AnimationTree["parameters/playback"]

func _on_death():
	AnimState.travel("death")
