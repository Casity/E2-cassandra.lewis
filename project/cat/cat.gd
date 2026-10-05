extends CharacterBody2D

const GRAVITY : float = 500.0
const WALL_GRAVITY : float = 50.0
const SPEED : float = 300.0
const JUMP_VELOCITY : float = -400.0
const WALL_PUSH : float = 200.0
const ACCELERATE :float = 5.0
const FRICTION :float = 40.0

@onready var coyote_timer : Timer = %CoyoteTimer
@onready var wall_timer : Timer = %WallTimer

var is_sliding = false


func _physics_process(delta: float) -> void: 
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	var wall_jump = jump()
	var direction = get_direction()
	
	if direction != Vector2.ZERO and not wall_jump:
		if is_on_floor():
			acceleration(direction)
			#floor_slide()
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
	if direction != Vector2.ZERO and velocity != Vector2.ZERO:
		if direction.dot(velocity) < 0:
			$AnimatedSprite2D2.play("slide")
	else:
		$AnimatedSprite2D2.play("none")
