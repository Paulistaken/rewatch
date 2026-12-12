class_name GunnScript
extends Node2D

@onready var ShootFromHere : Node2D = get_node("bullet_from_here")

@export var BulletToShott : PackedScene

func _process(delta: float) -> void:
	var parent : CharacterScript = get_parent().get_parent()
	if parent.DIRECTION.x > 0:
		self.scale.x = 1
	else:
		self.scale.x = -1

func _on_shoot():
	var bullet : BulletScript = BulletToShott.instantiate()
	bullet.global_position = ShootFromHere.global_position
	
	var parent : CharacterScript = get_parent().get_parent()
	bullet.Direction = parent.DIRECTION
	
	
	get_tree().root.add_child(bullet)
