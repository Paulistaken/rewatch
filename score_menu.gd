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

func run(p1score: int, p2score: int):
	print("AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")
	#self.show()
	p1_score = p1score
	p2_score = p2score
	#self.visible = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#self.hide()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	p1.text = str(p1_score)
	p2.text = str(p2_score)
	pass
