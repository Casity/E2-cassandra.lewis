extends Node2D

signal dill_picked_up


func _on_area_2d_body_entered(_body: Node2D) -> void:
	dill_picked_up.emit()
	queue_free()
