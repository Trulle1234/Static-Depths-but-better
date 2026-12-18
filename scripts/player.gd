extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D

@onready var coyote_timer: Timer = $CoyoteTimer
@onready var jump_buffer_timer: Timer = $JumpBufferTimer

@onready var score_label: Label = $Camera2D/Control/ScoreLabel

var facing_left = false

var coyote_time_active = false

var speed = 150
var jump_velocity = -200
var gravity_mult = 0.4

func _process(delta: float) -> void:
	score_label.text = str(Game.score)

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * speed
	
	if direction and facing_left != (direction < 0): # broken looks not right at all
		facing_left = direction < 0
		transform.x *= -1
	
	if is_on_floor():
		coyote_time_active = false
	else:
		if coyote_timer.is_stopped() and not coyote_time_active:
			coyote_timer.start()
			coyote_time_active = true
			
		velocity += get_gravity() * gravity_mult * delta
	
	if Input.is_action_just_pressed("jump"):
		if jump_buffer_timer.is_stopped():
			jump_buffer_timer.start()
	
	if not jump_buffer_timer.is_stopped() and (not coyote_timer.is_stopped() or is_on_floor()):
		velocity.y = jump_velocity
		jump_buffer_timer.stop()
		coyote_timer.stop()
		coyote_time_active = true
	
	move_and_slide()
