extends CharacterBody2D

const GRAVITY : float = 500.0
const WALL_GRAVITY : float = 50.0
const SPEED : float = 300.0
const JUMP_VELOCITY : float = -400.0
const WALL_PUSH : float = 200.0
const ACCELERATE :float = 5.0
const FRICTION :float = 35.0

@onready var coyote_timer : Timer = %CoyoteTimer
@onready var wall_timer : Timer = %WallTimer

var is_sliding = false
var is_level_playing = true


func _ready() -> void:
	$AnimatedSprite2D2.hide()


func _physics_process(delta: float) -> void: 
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	var wall_jump = jump()
	var direction = get_direction()
	if is_level_playing:
		if direction != Vector2.ZERO and not wall_jump:
			if is_on_floor():
				acceleration(direction)
				floor_slide()
			else: 
				velocity.x = move_toward(velocity.x, direction.x * SPEED, ACCELERATE)
			$AnimatedSprite2D.play("run")
		elif not wall_jump :
			velocity.x = move_toward(velocity.x,0, FRICTION)
			$AnimatedSprite2D.play("idle_1")
		if direction.x < 0:
			$AnimatedSprite2D.flip_h = true
		elif direction.x > 0:
			$AnimatedSprite2D.flip_h = false
		wall_slide(delta)
		var was_on_floor := is_on_floor()
		var was_on_wall := is_on_wall_only()
		move_and_slide()
		if was_on_wall and !is_on_wall_only():
			wall_timer.start()
		if was_on_floor and !is_on_floor():
			coyote_timer.start()
	else:
		_game_over_tween()
		$Camera2D/Hud.hide()


func acceleration(direction: Vector2) -> void:
	velocity.x = move_toward(velocity.x, direction.x * SPEED, ACCELERATE)


func get_direction() -> Vector2:
	var direction := Vector2.ZERO
	direction.x = Input.get_axis("move_left", "move_right")
	return direction.normalized()
	
	
func jump() -> bool:
	if Input.is_action_just_pressed("jump"):
		if is_on_floor() or (!coyote_timer.is_stopped() and velocity.y >=0):
			velocity.y = JUMP_VELOCITY
			return false
		if is_on_wall_only() or !wall_timer.is_stopped():
			var wall_direction := get_wall_normal()
			velocity.y = JUMP_VELOCITY
			velocity.x = wall_direction.x * WALL_PUSH
			return true
	return false
	
	
func wall_slide(delta) -> void:
	if is_on_wall_only():
		if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
			$AnimatedSprite2D.play("wall_slide")
			is_sliding = true
		else:
			is_sliding = false
	else: 
		is_sliding = false
	if is_sliding:
		velocity.y += (WALL_GRAVITY * delta)
		velocity.y = min(velocity.y, WALL_GRAVITY)
		
		
func floor_slide():
	var direction = get_direction()
	if direction != Vector2.ZERO and velocity != Vector2.ZERO and direction.dot(velocity) < 0:
		if !$AnimatedSprite2D2.is_playing():
			$AnimatedSprite2D2.show()
			$AnimatedSprite2D2.play("slide")


func _on_animated_sprite_2d_2_animation_finished() -> void:
	$AnimatedSprite2D2.hide()
	
	
func _game_over_tween():
	var tween = create_tween()
	tween.tween_property($Camera2D, "global_position" ,Vector2(589,150) , 1)
