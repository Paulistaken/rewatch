extends Node2D

var able_skip
var first_click_to_skip
var secend_click_to_skip
var click

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	able_skip=false
	first_click_to_skip=false
	secend_click_to_skip=false
	$logo.show()
	$Intro0.hide()
	$Intro1.hide()
	$Intro2.hide()
	await get_tree().create_timer(3.0).timeout
	able_skip=true
	
	#await get_tree().create_timer(2.0).timeout
	$logo.hide()
	$Intro0.show()
	
	await get_tree().create_timer(3.0).timeout
	$Intro0.hide()
	$Intro1.show()
	
	await get_tree().create_timer(4.0).timeout
	$Intro1.hide()
	$Intro2.show()
	await get_tree().create_timer(4.0).timeout
	 # Replace with function body.
	get_tree().change_scene_to_file("res://MainMenu.tscn")


func _input(event):
	click=Input.is_anything_pressed()
	if click:
		if	able_skip:
			
			secend_click_to_skip=true
				
			if	secend_click_to_skip:
				await get_tree().create_timer(1.0).timeout
				get_tree().change_scene_to_file("res://MainMenu.tscn")
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
