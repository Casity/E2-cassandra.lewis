extends Node2D

@onready var dill = $BigDill
@onready var bear = $Bear
@onready var bat = $Bat
@onready var cat = $Cat
@onready var world_text = $WorldText

var balls_collected = 0
var toys_collected = 0


func _ready() -> void:
	await get_tree().create_timer(0.5).timeout
	for ball in get_tree().get_nodes_in_group("ball"):
		ball.ball_picked_up.connect(_on_ball_picked_up)
	dill.dill_picked_up.connect(_on_dill_picked_up)
	bear.bear_picked_up.connect(_on_bear_picked_up)
	bat.bat_picked_up.connect(_on_bat_picked_up)
	world_text.toys_deliverd.connect(check_win_condition)


func check_win_condition():
	match toys_collected:
		0:
			$WorldText/PrincessText.text = str("You brought me nothing! Leave and bring me my toys")
		1: 
			$WorldText/PrincessText.text = str("This is only one toy! Bring me 2 more toys")
		2:
			$WorldText/PrincessText.text = str("Can you count this is 2! Come back with the other toy")
		3:
			get_tree().change_scene_to_file.call_deferred("res://ui/win_screen.tscn")


func get_balls_collected(balls: int) -> int:
	balls = balls + 1
	balls_collected = balls
	return balls


func _on_ball_picked_up():
	$Cat/Camera2D/Hud/balls_found.text = str("X ", get_balls_collected(balls_collected))
	


func _on_dill_picked_up():
	$Cat/Camera2D/Hud/BigDill.show()
	toys_collected = add_toys(toys_collected)
	


func _on_bear_picked_up():
	$Cat/Camera2D/Hud/Bear.show()
	toys_collected = add_toys(toys_collected)
	


func _on_bat_picked_up():
	$Cat/Camera2D/Hud/Bat.show()
	toys_collected = add_toys(toys_collected)
	


func add_toys(toy) -> int:
	toy = toy + 1
	return toy
