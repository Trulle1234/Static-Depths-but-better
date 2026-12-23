extends Node2D

@onready var horn_audio: AudioStreamPlayer = $HornAudio
@onready var death_audio: AudioStreamPlayer = $DeathAudio

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func play_horn():
	horn_audio.play()

func play_death_splash():
	death_audio.play()
