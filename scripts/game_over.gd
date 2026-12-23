extends Control

@onready var label: Label = $Label
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer

func _ready() -> void:
	audio.play()
	label.text = label.text.replace("0", str(Game.score))

func _on_replay_button_pressed() -> void:
	Game.reset()
	Game.current_level = 1
	AlwaysPlayingAudio.play_horn()
	get_tree().change_scene_to_file("res://scenes/levels/level_1.tscn")
