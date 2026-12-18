extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var coyote_timer: Timer = $CoyoteTimer
@onready var jump_buffer_timer: Timer = $JumpBufferTimer

var coyote_time_active = false

var speed = 150
var jump_velocity = -200
var gravity_mult = 0.4

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
		sprite_2d.flip_h = false if direction == 1 else true
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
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
