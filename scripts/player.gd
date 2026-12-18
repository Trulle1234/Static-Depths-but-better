extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D

var speed = 150
var jump_velocity = -200
var gravity_mult = 0.4

func _physics_process(delta: float) -> void:
	if not is_on_floor():
				velocity += get_gravity() * gravity_mult * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
		sprite_2d.flip_h = false if direction == 1 else true
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
