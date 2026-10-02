extends Control

var number_of_balls : int =  0


func _on_replay_pressed() -> void:
	get_tree().change_scene_to_file("res://world/world.tscn")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://ui/menu.tscn")
