extends Node2D

signal ball_picked_up


func _on_area_2d_body_entered(_body: Node2D) -> void:
	ball_picked_up.emit()
	queue_free()
