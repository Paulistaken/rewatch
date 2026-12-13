extends Node2D


func _on_remove_t_timeout() -> void:
	queue_free()
