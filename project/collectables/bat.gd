extends Node2D

signal bat_picked_up


func _on_area_2d_body_entered(_body: Node2D) -> void:
	bat_picked_up.emit()
	queue_free()
