extends Control

@onready var warning: ColorRect = $Warning
@onready var play_button: Button = $PlayButton

const CHANGING_NOISE = preload("uid://6701xcjqneis")
const STILL_NOISE = preload("uid://bm53f6xpsfu8u")
const SLOW_NOISE = preload("uid://dpvmmjijjy1xo")

# extra safty to make sure warning is always shown and no noise is showm
func _ready() -> void:
	warning.show()
	CHANGING_NOISE.set_shader_parameter("on", false)
	STILL_NOISE.set_shader_parameter("on", false)
	SLOW_NOISE.set_shader_parameter("on", false)

func _on_continue_button_pressed() -> void:
	warning.hide()
	CHANGING_NOISE.set_shader_parameter("on", true)
	STILL_NOISE.set_shader_parameter("on", true)
	SLOW_NOISE.set_shader_parameter("on", true)

func _on_exit_button_pressed() -> void:
	get_tree().quit()

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://odwxflady45t") # level 1
	Game.current_level = 1
