extends Sprite2D

@export var SPEED : float = 1

func _process(delta: float) -> void:
	self.rotation += SPEED * delta
