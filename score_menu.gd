class_name ScoreMenu
extends Control

func pause():
	get_tree().paused = true
	
func resume():
	get_tree().paused = false

@onready var p1 = $PanelContainer/VBoxContainer/HBoxContainer/p1
@onready var p2 = $PanelContainer/VBoxContainer/HBoxContainer/p2
@onready var timer = $PanelContainer/VBoxContainer/timer

var p1_score:int
var p2_score:int

@onready var HideTimer : Timer = $HideTimer
@onready var time_text = $PanelContainer/VBoxContainer/timer

func run(p1score: int, p2score: int):
	#self.show()
	p1_score += p1score
	p2_score += p2score
	
	if Db.lives==p1_score:
		Db.winner_blue_or_red=1
		Db.is_outro=true
	
	if Db.lives==p2_score:
		Db.winner_blue_or_red=0
		Db.is_outro=true
		
	
	
	self.visible = true
	HideTimer.start()
	#self.visible = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.hide()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var time_left : int = HideTimer.time_left * 100
	time_text.text = str(time_left)
	p1.text = str(p1_score)
	p2.text = str(p2_score)
	pass


func _on_hide_timer_timeout() -> void:
	self.visible = false
