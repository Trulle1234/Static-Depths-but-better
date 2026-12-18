extends Node2D

const CHANGING_NOISE = preload("uid://6701xcjqneis")
const STILL_NOISE = preload("uid://bm53f6xpsfu8u")

var noise_tween: Tween

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("color"):
		CHANGING_NOISE.set_shader_parameter("color", not CHANGING_NOISE.get_shader_parameter("color"))
		STILL_NOISE.set_shader_parameter("color", not STILL_NOISE.get_shader_parameter("color"))
	elif event.is_action_pressed("seed"):
		CHANGING_NOISE.set_shader_parameter("seed", randi())
		STILL_NOISE.set_shader_parameter("seed", randi())
	elif event.is_action_pressed("on"):
		CHANGING_NOISE.set_shader_parameter("on", not CHANGING_NOISE.get_shader_parameter("on"))
		STILL_NOISE.set_shader_parameter("on", not STILL_NOISE.get_shader_parameter("on"))

func replay() -> void:
	get_tree().reload_current_scene()
	await get_tree().scene_changed
	
	while Input.is_action_pressed("replay"):
		await get_tree().process_frame

	CHANGING_NOISE.set_shader_parameter("fps", 45.0)
	get_tree().paused = false
