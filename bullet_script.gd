class_name BulletScript
extends CharacterBody2D

@export var Speed : float = 900
@export var Direction : Vector2
@export var DeathTime : float = 2.5

@onready var DeathTimer : Timer = get_node("DeathTimer")

func _on_ready() -> void:
	DeathTimer.wait_time = DeathTime
	DeathTimer.start()

func _physics_process(delta: float) -> void:
	velocity = Direction * Speed
	if move_and_slide():
		destroy()

func destroy():
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var other : Node2D = collision.get_collider()
		if other.is_in_group("Damagable"):
			other.damage()
	queue_free()


func _on_death_timer_timeout() -> void:
	destroy()
