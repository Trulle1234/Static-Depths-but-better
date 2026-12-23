extends Area2D

const CHANGING_NOISE = preload("uid://6701xcjqneis")
const SLOW_NOISE = preload("uid://dpvmmjijjy1xo")

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("replay") and get_tree().paused:
		Game.replay()

func _on_body_entered(_body: Node2D) -> void:
	AlwaysPlayingAudio.play_death_splash()
	
	await get_tree().process_frame
	Game.level_score = 0
	
	get_tree().paused = true
	CHANGING_NOISE.set_shader_parameter("fps", 0)
	SLOW_NOISE.set_shader_parameter("fps", 0)
