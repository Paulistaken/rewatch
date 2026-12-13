class_name ScoreMenu
extends Control

func pause():
	get_tree().paused = true
	
func resume():
	get_tree().paused = false

@onready var p1 = $PanelContainer/VBoxContainer/HBoxContainer/p1
@onready var p2 = $PanelContainer/VBoxContainer/HBoxContainer/p2
@onready var timer = $PanelContainer/VBoxContainer/timer


@onready var HideTimer : Timer = $HideTimer
@onready var time_text = $PanelContainer/VBoxContainer/timer

func run(p1score: int, p2score: int):
	#self.show()
	Db.p1_score += p1score
	Db.p2_score += p2score
	
	print(Db.p1_score)
	print(Db.p2_score)
	print(Db.lives)
	
	if Db.lives==Db.p1_score:
		Db.winner_blue_or_red=1
		Db.is_outro=true
	
	if Db.lives==Db.p2_score:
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
	p1.text = str(Db.p1_score)
	p2.text = str(Db.p2_score)


func _on_hide_timer_timeout() -> void:
	self.visible = false
