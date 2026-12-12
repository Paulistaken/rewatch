class_name BulletScript
extends CharacterBody2D

@export var Speed : float = 900
@export var Direction : Vector2
@export var DeathTime : float = 2.5



@onready var DeathTimer : Timer = $DeathTimer

@onready var ParentId : int

func _ready() -> void:
	DeathTimer.wait_time = DeathTime
	DeathTimer.start()
	print(DeathTimer.is_stopped())

func _do_init(PlayerNumber) -> void:
	if PlayerNumber == 0:
		set_collision_mask_value(1,true)
		set_collision_mask_value(2,false)
		set_collision_mask_value(3,true)
		set_collision_mask_value(4,true)
	elif PlayerNumber == 1:
		set_collision_mask_value(1,true)
		set_collision_mask_value(2,true)
		set_collision_mask_value(3,false)
		set_collision_mask_value(4,true)
	else:
		set_collision_mask_value(1,true)
		set_collision_mask_value(2,true)
		set_collision_mask_value(3,true)
		set_collision_mask_value(4,true)
	

func _physics_process(delta: float) -> void:
	self.rotation = self.Direction.angle()
	velocity = Direction * Speed
	if move_and_slide():
		destroy()

func destroy():
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var other : Node2D = collision.get_collider()
		if other.is_in_group("Damagable"):
			var othernode : CharacterScript = other
			if not othernode.Id == ParentId:
				other.damage()
				queue_free()
		else:
			queue_free()


func _on_death_timer_timeout() -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Damagable"):
		var othernode : CharacterScript = body
		if not othernode.Id == ParentId:
			othernode.damage()
			queue_free()
	else:
		queue_free()
