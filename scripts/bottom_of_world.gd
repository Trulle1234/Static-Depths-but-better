extends Area2D

const CHANGING_NOISE = preload("uid://6701xcjqneis")

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("replay") and get_tree().paused:
		Game.replay()

func _on_body_entered(body: Node2D) -> void:
	await get_tree().process_frame
	get_tree().paused = true
	CHANGING_NOISE.set_shader_parameter("fps", 0)
