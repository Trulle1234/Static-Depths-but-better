extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	Game.current_level += 1
	await get_tree().process_frame
	
	var next_path = "res://scenes/levels/level_" + str(Game.current_level) + ".tscn"
	
	if ResourceLoader.exists(next_path):
		get_tree().change_scene_to_file(next_path)
	else:
		Game.current_level -= 1
		print("no more levels!") # add win screen here
