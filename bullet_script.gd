class_name BulletScript
extends CharacterBody2D

@export var Speed : float = 900
@export var Direction : Vector2

func _physics_process(delta: float) -> void:
	velocity = Direction * Speed
	move_and_slide()
