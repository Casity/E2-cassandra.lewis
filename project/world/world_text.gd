extends Control

signal toys_deliverd


func _on_button_pressed() -> void:
	toys_deliverd.emit()
