extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	Game.score += Game.level_score
	Game.level_score = 0
	Game.current_level += 1
	await get_tree().process_frame
	
	AlwaysPlayingAudio.play_horn()
	
	var next_path = "res://scenes/levels/level_" + str(Game.current_level) + ".tscn"
	
	if ResourceLoader.exists(next_path):
		get_tree().change_scene_to_file(next_path)
	else:
		Game.current_level -= 1
		get_tree().change_scene_to_file("uid://5sv4s1mill6h") # game over screen
