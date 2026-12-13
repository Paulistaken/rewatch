extends Node2D

var options = false



@onready var start_menu = $Control/VBoxContainer
@onready var game_menu = $Control/GemeOption

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_menu.visible = false
	start_menu.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func _on_start_pressed() -> void:
	game_menu.visible = true
	start_menu.visible = false

func _on_options_pressed() -> void:
	pass

func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	game_menu.visible = false
	start_menu.visible = true


func _on_spin_box_value_changed(value: float) -> void:
	Db.lives=int(value)
