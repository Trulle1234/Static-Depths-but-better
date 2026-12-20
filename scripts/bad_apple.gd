extends Control

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("replay"):
		Game.level_score = 0
		get_tree().change_scene_to_file("res://scenes/levels/level_" + str(Game.current_level) + ".tscn")
