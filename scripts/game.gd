extends Node2D

const CHANGING_NOISE = preload("uid://6701xcjqneis")
const STILL_NOISE = preload("uid://bm53f6xpsfu8u")
const SLOW_NOISE = preload("uid://dpvmmjijjy1xo")

signal score_changed

var noise_tween: Tween

var typed_buffer = ""

var current_level = 0

var score = 0
var level_score = 0

func _ready() -> void:
	score_changed.emit()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("color"):
		CHANGING_NOISE.set_shader_parameter("color", not CHANGING_NOISE.get_shader_parameter("color"))
		STILL_NOISE.set_shader_parameter("color", not STILL_NOISE.get_shader_parameter("color"))
		SLOW_NOISE.set_shader_parameter("color", not SLOW_NOISE.get_shader_parameter("color"))

	elif event.is_action_pressed("seed"):
		CHANGING_NOISE.set_shader_parameter("seed", randi())
		STILL_NOISE.set_shader_parameter("seed", randi())
		SLOW_NOISE.set_shader_parameter("seed", randi())
		
	elif event.is_action_pressed("on"):
		CHANGING_NOISE.set_shader_parameter("on", not CHANGING_NOISE.get_shader_parameter("on"))
		STILL_NOISE.set_shader_parameter("on", not STILL_NOISE.get_shader_parameter("on"))
		SLOW_NOISE.set_shader_parameter("on", not SLOW_NOISE.get_shader_parameter("on"))

func _unhandled_key_input(event: InputEvent) -> void:
	if event.pressed and not event.echo:
		if event.unicode > 0:
			var character = char(event.unicode).to_lower()
			typed_buffer += character
			
			if typed_buffer.length() > 64:
				typed_buffer = typed_buffer.right(64)
			
			if typed_buffer.ends_with("apple".to_lower()) and current_level > 0:
				typed_buffer = ""
				get_tree().change_scene_to_file("uid://d2ehvcb6wpplu") # bad apple

func replay():
	get_tree().reload_current_scene()
	await get_tree().scene_changed
	
	while Input.is_action_pressed("replay"):
		await get_tree().process_frame
	
	CHANGING_NOISE.set_shader_parameter("fps", 45)
	SLOW_NOISE.set_shader_parameter("fps", 2)
	get_tree().paused = false

func reset():
	typed_buffer = ""
	current_level = 0
	score = 0
	level_score = 0
