extends Node2D

@export var GunsToSpawn : Array[PackedScene]

@onready var gun_spawner : PackedScene = load("res://guns/weapon_pickup.tscn")

func _ready() -> void:
	_on_spawn_timer_timeout()

func _on_spawn_timer_timeout() -> void:
	if get_tree().get_node_count_in_group("pickup") >= 3:
		return
	var spawn_points = get_tree().get_nodes_in_group("spawnpoints")
	if spawn_points.size() == 0:
		return
	var rnd = randi_range(0,spawn_points.size()-1)
	var rnd2 = randi_range(0,GunsToSpawn.size()-1)
	
	var spawner : WeaponPickup = gun_spawner.instantiate()
	spawner.WeaponToGet = GunsToSpawn[rnd2]
	spawner.global_position = spawn_points[rnd].global_position
	add_child(spawner)
	
	
