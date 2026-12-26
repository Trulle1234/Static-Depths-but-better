extends Control

@onready var fullscreen_button: CheckButton = $VBoxContainer/Graphics/Fulscreen/CheckButton
@onready var color_noise_button: CheckButton = $VBoxContainer/Graphics/ColorNoise/CheckButton
@onready var noise_speed_slider: HSlider = $VBoxContainer/Graphics/NoiseSpeed/HSlider
@onready var vsync_button: CheckButton = $VBoxContainer/Graphics/VSync/CheckButton

@onready var master_volume_slider: HSlider = $VBoxContainer/Audio/MasterVolume/HSlider
@onready var sfx_volume_slider: HSlider = $VBoxContainer/Audio/SFXVolume/HSlider
@onready var ambiance_volume_slider: HSlider = $VBoxContainer/Audio/AmbianceVolume/HSlider

const CHANGING_NOISE = preload("uid://6701xcjqneis")
const STILL_NOISE = preload("uid://bm53f6xpsfu8u")
const SLOW_NOISE = preload("uid://dpvmmjijjy1xo")

func _ready() -> void:
	var window_mode = DisplayServer.window_get_mode()
	fullscreen_button.button_pressed = window_mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	color_noise_button.button_pressed = CHANGING_NOISE.get_shader_parameter("color")
	noise_speed_slider.value = CHANGING_NOISE.get_shader_parameter("fps")
	vsync_button.button_pressed = DisplayServer.window_get_vsync_mode() != DisplayServer.VSYNC_DISABLED
	
	master_volume_slider.value = get_bus_volume("Master")
	sfx_volume_slider.value = get_bus_volume("SFX")
	ambiance_volume_slider.value = get_bus_volume("Ambiance")
	
	master_volume_slider.value_changed.connect(func(val): set_bus_volume("Master", val))
	sfx_volume_slider.value_changed.connect(func(val): set_bus_volume("SFX", val))
	ambiance_volume_slider.value_changed.connect(func(val): set_bus_volume("Ambiance", val))

# graphics

func _on_fullscreen_button_toggled(toggled_on: bool) -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN if toggled_on else DisplayServer.WINDOW_MODE_WINDOWED)

func _on_color_noise_button_toggled(toggled_on: bool) -> void:
	CHANGING_NOISE.set_shader_parameter("color", toggled_on)
	STILL_NOISE.set_shader_parameter("color", toggled_on)
	SLOW_NOISE.set_shader_parameter("color", toggled_on)

func _on_noise_speed_slider_value_changed(value: float) -> void:
	CHANGING_NOISE.set_shader_parameter("fps", value)

func _on_vsync_button_toggled(toggled_on: bool) -> void:
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED if toggled_on else DisplayServer.VSYNC_DISABLED)

# audio

func set_bus_volume(bus_name: String, linear_value: float) -> void:
	var bus_idx := AudioServer.get_bus_index(bus_name)
	AudioServer.set_bus_volume_db(bus_idx, linear_to_db(maxf(linear_value, 0)))
	
func get_bus_volume(bus_name):
	var bus_idx = AudioServer.get_bus_index(bus_name)
	return db_to_linear(AudioServer.get_bus_volume_db(bus_idx))
