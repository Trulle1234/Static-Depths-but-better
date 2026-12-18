extends Node2D

const CHANGING_NOISE = preload("uid://6701xcjqneis")
const STILL_NOISE = preload("uid://bm53f6xpsfu8u")

func _ready() -> void:
	CHANGING_NOISE.set_shader_parameter("on", true)
	STILL_NOISE.set_shader_parameter("on", true)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("color"):
		CHANGING_NOISE.set_shader_parameter("color", not CHANGING_NOISE.get_shader_parameter("color"))
		STILL_NOISE.set_shader_parameter("color", not STILL_NOISE.get_shader_parameter("color"))
	elif event.is_action_pressed("seed"):
		CHANGING_NOISE.set_shader_parameter("seed", randi_range(0, 6000))
		STILL_NOISE.set_shader_parameter("seed", randi_range(0, 6000))
	elif event.is_action_pressed("on"):
		CHANGING_NOISE.set_shader_parameter("on", not CHANGING_NOISE.get_shader_parameter("on"))
		STILL_NOISE.set_shader_parameter("on", not STILL_NOISE.get_shader_parameter("on"))
