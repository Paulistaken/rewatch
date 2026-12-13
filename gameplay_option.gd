extends Node2D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	
	
	print("wartości globalne ",Db.max_gun," ",Db.max_clone," ",Db.map)
	
	get_tree().change_scene_to_file("res://scenaguwna.tscn")
	
	
	
	
	 # Replace with function body.


func _on_gun_tab_selected(tab_g: int) -> void:
	Db.max_gun=tab_g


func _on_clon_tab_selected(tab_c: int) -> void:
	Db.AllGhosts_limit=tab_c


func _on_map_item_selected(index: int) -> void:
	Db.map=index
