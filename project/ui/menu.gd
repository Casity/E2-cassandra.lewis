extends Control


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://world/world.tscn")


func _ready() -> void:
	AudioStreamPlayerGlobal.play_level_music()
