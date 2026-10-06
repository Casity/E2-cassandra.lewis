extends Node2D

@onready var dill := $BigDill
@onready var bear := $Bear
@onready var bat := $Bat
@onready var cat := $Cat
@onready var world_text : Control = $WorldText
@onready var win_screen : Control = %WinScreen

var balls_collected : int = 0
var toys_collected : int = 0


func _ready() -> void:
	await get_tree().create_timer(0.5).timeout
	for ball in get_tree().get_nodes_in_group("ball"):
		ball.picked_up.connect(_on_ball_picked_up)
	dill.picked_up.connect(_on_dill_picked_up)
	bear.picked_up.connect(_on_bear_picked_up)
	bat.picked_up.connect(_on_bat_picked_up)
	world_text.toys_deliverd.connect(_count_toys_delivered)


func _count_toys_delivered():
	match toys_collected:
		0:
			$WorldText/PrincessText.text = str("You brought me nothing! Leave and bring me my toys")
			$MeowAudio.play()
		1: 
			$WorldText/PrincessText.text = str("This is only one toy! Bring me 2 more toys")
			$MeowAudio.play()
		2:
			$WorldText/PrincessText.text = str("Can you count this is 2! Come back with the other toy")
			$MeowAudio.play()
		3:
			win_screen.show()
			%WinScreen/FinalNumberOfBalls.text = str("Balls Collected: ",balls_collected )
			cat.is_level_playing = false


func get_balls_collected(balls: int) -> int:
	balls = balls + 1
	balls_collected = balls
	return balls


func _on_ball_picked_up():
	$BallAudio.play()
	$Cat/Camera2D/Hud/balls_found.text = str("X ", get_balls_collected(balls_collected))


func _on_dill_picked_up():
	$ToyAudio.play()
	$Cat/Camera2D/Hud/BigDill.show()
	toys_collected = add_toys(toys_collected)


func _on_bear_picked_up():
	$ToyAudio.play()
	$Cat/Camera2D/Hud/Bear.show()
	toys_collected = add_toys(toys_collected)


func _on_bat_picked_up():
	$ToyAudio.play()
	$Cat/Camera2D/Hud/Bat.show()
	toys_collected = add_toys(toys_collected)


func add_toys(toy) -> int:
	toy = toy + 1
	return toy
