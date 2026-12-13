extends MarginContainer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenaguwna.tscn")


func _on_gun_tab_selected(tab_g: int) -> void:
	Db.max_gun=tab_g


func _on_clon_tab_selected(tab_c: int) -> void:
	var tabs : Array = [6,8,10,15,20]
	Db.AllGhosts_limit=tabs[tab_c]
	print(Db.AllGhosts_limit)


func _on_map_item_selected(index: int) -> void:
	Db.map=index


func _on_check_box_toggled(toggled_on: bool) -> void:
	Db.DoAllGhosts = toggled_on # Replace with function body.
