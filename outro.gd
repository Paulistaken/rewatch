extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Outro0Blue.hide()
	$Outro1Blue.hide()
	$Outro0Red.hide()
	$Outro1Red.hide()
	
	if Db.winner_blue_or_red:
		$Outro0Blue.show()
		$Outro1Blue.hide()
		await get_tree().create_timer(4.66).timeout
		$Outro0Blue.hide()
		$Outro1Blue.show()
		await get_tree().create_timer(4.66).timeout
		$Outro1Blue.hide()
		await get_tree().create_timer(4.66).timeout
		get_tree().change_scene_to_file("res://MainMenu.tscn")
	else:
		$Outro0Red.show()
		$Outro1Red.hide()
		await get_tree().create_timer(4.66).timeout
		$Outro0Red.hide()
		$Outro1Red.show()
		await get_tree().create_timer(4.66).timeout
		$Outro1Red.hide()
		await get_tree().create_timer(4.66).timeout
		get_tree().change_scene_to_file("res://MainMenu.tscn")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
