extends Camera2D

@export var Player1 : Player
@export var Player2 : Player

@export var screen_size : float = 100

var target_zoom = 1

func _process(delta):
	var pyr1 = Player1.Charscr
	var pyr2 = Player2.Charscr
	var dist1 = global_position.distance_to(pyr1.global_position)
	var dist2 = global_position.distance_to(pyr2.global_position)
	var distmax = max(dist1,dist2)
	if distmax > screen_size:
		target_zoom = screen_size / distmax
	else:
		target_zoom = 1

	self.zoom.x = move_toward(self.zoom.x, target_zoom, 0.1)
	self.zoom.y = move_toward(self.zoom.y, target_zoom, 0.1)
	self.zoom = Vector2(0.45,0.45)
