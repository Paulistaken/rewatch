class_name GunnScript
extends Node2D

@onready var ShootFromHere : Node2D = $bullet_from_here
@onready var FireRateTimer : Timer = $FireRateTimer
@onready var fire_sound : AudioStreamPlayer2D = $shootSound

@onready var sprite : Sprite2D = $Stupidahhcube

@export var BulletToShott : PackedScene
@export var FireRate : float
@export var FireSound : AudioStream
@export var RecoilStrengh : float = 40
@export var RecoilStrenghMove : float = 800
@export var RecoilStrenghAngle : float = 45
@export var BulletAmount : int = 1
@export var BulletVarience : float = 5
@export var FixedBulletAngle : float = 0

var can_shoot : bool = true
var recoil_current : float = 0

func _ready() -> void:
	FireRateTimer.wait_time = FireRate
	fire_sound.stream = FireSound
	var parent : CharacterScript = get_parent().get_parent()
	if parent.PlayerNumber >= 2:
		fire_sound.volume_linear = 0.4

func _process(delta: float) -> void:
	if abs(sprite.position.x + recoil_current) < 0.1:
		recoil_current = 0
	
	sprite.rotation = lerp_angle(sprite.rotation,0,delta*5)
	
	if recoil_current == 0:
		sprite.position.x = move_toward(sprite.position.x, -recoil_current, RecoilStrengh/16.0)
	else:
		sprite.position.x = move_toward(sprite.position.x, -recoil_current, RecoilStrengh/3.0)
		
		
	var parent : CharacterScript = get_parent().get_parent()
	if parent.DIRECTION.x > 0:
		self.scale.x = 1
	else:
		self.scale.x = -1

func _on_shoot():
	if can_shoot:
		recoil_current = RecoilStrengh
		sprite.rotation = -RecoilStrenghAngle
		
		fire_sound.play()
		var parent : CharacterScript = get_parent().get_parent()
		parent.velocity.x -= parent.DIRECTION.x * RecoilStrenghMove
		
		for _i in range(0,BulletAmount):
			var bullet : BulletScript = BulletToShott.instantiate()
			bullet._do_init(parent.PlayerNumber)
			bullet.global_position = ShootFromHere.global_position
			var direction_base = parent.DIRECTION
			if self.scale.x > 0:
				bullet.Direction = direction_base.rotated(deg_to_rad(randf_range(-BulletVarience,BulletVarience))).rotated(deg_to_rad(-FixedBulletAngle))
			else:
				bullet.Direction = direction_base.rotated(deg_to_rad(randf_range(-BulletVarience,BulletVarience))).rotated(deg_to_rad(FixedBulletAngle))
			bullet.ParentId = parent.Id
			bullet.PlayerNumber = parent.PlayerNumber
			get_tree().root.add_child(bullet)
		FireRateTimer.start()
		can_shoot = false


func _on_fire_rate_timer_timeout() -> void:
	can_shoot = true
