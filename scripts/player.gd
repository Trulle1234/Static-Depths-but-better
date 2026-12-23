extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var coyote_timer: Timer = $CoyoteTimer
@onready var jump_buffer_timer: Timer = $JumpBufferTimer

@onready var score_label: Label = $Control/ScoreLabel

@onready var jump_audio: AudioStreamPlayer2D = $JumpAudio
@onready var landing_audio: AudioStreamPlayer2D = $LandingAudio

var facing_left = false

var coyote_time_active = false

var speed = 150
var jump_velocity = -200
var gravity_mult = 0.4

var airtime = 0.0

func _ready() -> void:
	Game.score_changed.connect(update_score_label)
	update_score_label()

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * speed
	
	if direction:
		facing_left = direction < 0
	sprite_2d.flip_h = facing_left
	
	if is_on_floor():
		coyote_time_active = false
	else:
		if coyote_timer.is_stopped() and not coyote_time_active:
			coyote_timer.start()
			coyote_time_active = true
	
		velocity += get_gravity() * gravity_mult * delta
	
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer.start()
	
	if not jump_buffer_timer.is_stopped() and (not coyote_timer.is_stopped() or is_on_floor()):
		jump_audio.pitch_scale = randf_range(0.9, 1.1)
		jump_audio.play()
	
		velocity.y = jump_velocity
		jump_buffer_timer.stop()
		coyote_timer.stop()
		coyote_time_active = true
	
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if not is_on_floor():
		airtime += delta
	else:
		if not was_on_floor and airtime >= 0.2:
			landing_audio.pitch_scale = randf_range(0.8, 1.1)
			landing_audio.play()
		
		airtime = 0.0

func update_score_label():
	score_label.text = str(Game.score + Game.level_score)
