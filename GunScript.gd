class_name GunnScript
extends Node2D

@onready var ShootFromHere : Node2D = $bullet_from_here
@onready var FireRateTimer : Timer = $FireRateTimer
@onready var fire_sound : AudioStreamPlayer2D = $shootSound

@export var BulletToShott : PackedScene
@export var FireRate : float
@export var FireSound : AudioStream

var can_shoot : bool = true

func _ready() -> void:
	FireRateTimer.wait_time = FireRate

func _process(delta: float) -> void:
	var parent : CharacterScript = get_parent().get_parent()
	if parent.DIRECTION.x > 0:
		self.scale.x = 1
	else:
		self.scale.x = -1

func _on_shoot():
	if can_shoot:
		fire_sound.play()
		var parent : CharacterScript = get_parent().get_parent()
		var bullet : BulletScript = BulletToShott.instantiate()
		bullet._do_init(parent.PlayerNumber)
		bullet.global_position = ShootFromHere.global_position
		bullet.Direction = parent.DIRECTION
		get_tree().root.add_child(bullet)
		FireRateTimer.start()
		can_shoot = false


func _on_fire_rate_timer_timeout() -> void:
	can_shoot = true
