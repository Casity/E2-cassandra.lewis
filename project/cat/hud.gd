extends Control

@export var world = PackedScene

func _ready() -> void:
	world.toy_collected.connect(on_toy_picked_up)


func on_toy_picked_up(toy) -> void:
	if toy == dill:
		$BigDill.show()
