class_name FunnyHat
extends Node2D

@onready var sprite : Sprite2D = $Sprite2D

func random_hat():
	var rand1 : int = randi_range(0,3)
	var rand2 : int = randi_range(0,3)
	sprite.region_rect.position.x = 512 * rand1
	sprite.region_rect.position.y = 512 * rand2
	
func _ready():
	random_hat()
