extends Node2D

@onready var ResetRoundTimer = $ResetRoundTimer
@onready var RoundGraceTimer = $RoundGraceTimer
@onready var p1 : Player = $player1
@onready var p2 : Player = $player2

@onready var map1 : TileMapLayer = $map1
@onready var map2 : TileMapLayer = $map2
@onready var map3 : TileMapLayer = $map3

@onready var map1pp : PackedScene = load("res://spawnpoints/spawnpoints1.tscn")
@onready var map2pp : PackedScene = load("res://spawnpoints/spawnpoints_2.tscn")
@onready var map3pp : PackedScene = load("res://spawnpoints/spawnpoints_3.tscn")

@onready var map_position :  Vector2 = $map1.global_position

# Called when the node enters the scene tree for the first time.
var reset_running : bool = false
var round_grace : bool = false

@onready var musicePlayer : AudioStreamPlayer2D = $"offer your life to music NOW!/AudioStreamPlayer2D"

func load_map(selected_map : int) -> void:
	var maps = [map1, map2, map3]
	var mapspp : Array[PackedScene] = [map1pp,map2pp,map3pp]
	for map in maps:
		map.global_position = Vector2(400000, 4000000)
	maps[selected_map].global_position = map_position
	maps[selected_map].visible = true
	add_child(mapspp[selected_map].instantiate())

func _ready() -> void:
	musicePlayer.play()
	load_map(Db.map)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if round_grace:
		musicePlayer.volume_linear = 0.25
		var ghosts = get_tree().get_nodes_in_group("Ghosts")
		for ghost in ghosts:
			var ghst : Scawwy = ghost
			ghst.Charscr.global_position = Vector2(200000,400000)
	elif reset_running:
		musicePlayer.volume_linear = 2
	else:
		musicePlayer.volume_linear = 1
		
	
@onready var scoremenu : ScoreMenu = $Camera2D/CanvasLayer/ScoreMenu



func reset_round():
	if not reset_running:
		reset_running = true
		scoremenu.run(p2.damageTaken,p1.damageTaken)
		p1.damageTaken = 0
		p2.damageTaken = 0
		
		p1.Charscr.teleport_to_position(Vector2(7500000,-41000000))
		p2.Charscr.teleport_to_position(Vector2(7500000,-41000000))
		
		ResetRoundTimer.start()
		if Db.is_outro:
			Db.AllGhosts = []
			Db.p1_score = 0
			Db.p2_score = 0
			Db.is_outro = false
			Db.DoAllGhosts = false
			Db.AllGhosts_limit = 6
			Db.lives = 10;
			Db.map = 0
			get_tree().change_scene_to_file("res://outro.tscn")

func _on_reset_round_timer_timeout() -> void:
	p1.damageTaken = 0
	p2.damageTaken = 0
	reset_running = false
	get_tree().call_group("Players","reset_round")
	RoundGraceTimer.start()
	round_grace = true


func _on_round_grace_timer_timeout() -> void:
	round_grace = false
	get_tree().call_group("Ghosts", "_do_reset")
	get_tree().call_group("Ghosts","reset_round")
