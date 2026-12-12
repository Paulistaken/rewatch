extends Node2D

@onready var ResetRoundTimer = $ResetRoundTimer
@onready var p1 : Player = $player1
@onready var p2 : Player = $player2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
@onready var scoremenu : ScoreMenu = $Camera2D/CanvasLayer/ScoreMenu

var reset_running : bool = false

func reset_round():
	if not reset_running:
		reset_running = true
		scoremenu.run(p2.damageTaken,p1.damageTaken)
		p1.damageTaken = 0
		p2.damageTaken = 0
		
		p1.Charscr.global_position = Vector2(10000,1000)
		p2.Charscr.global_position = Vector2(-10000,1000)
		
		ResetRoundTimer.start()


func _on_reset_round_timer_timeout() -> void:
	reset_running = false
	get_tree().call_group("Players","reset_round")
	get_tree().call_group("Ghosts", "_do_reset")
