extends Node2D

@onready var p1 = $player1
@onready var p2 = $player2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
@onready var scoremenu : ScoreMenu = $Camera2D/CanvasLayer/ScoreMenu

func reset_round():
	scoremenu.run(p2.damageTaken,p1.damageTaken)
	get_tree().call_group("Players","reset_round")
