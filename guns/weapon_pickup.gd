class_name WeaponPickup
extends Node2D

@export var WeaponToGet : PackedScene
@onready var PickUpEffect : PackedScene = load("res://guns/pickup_effect.tscn")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Damagable"):
		if body.get_parent().is_in_group("Players"):
			var characternode : CharacterScript = body
			var playernode : Player = body.get_parent()
			
			playernode.get_gun(WeaponToGet)
			
			var effect = PickUpEffect.instantiate()
			effect.global_position.x = global_position.x
			add_sibling(effect)
			
			queue_free()
			
