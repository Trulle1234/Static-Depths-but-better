extends Area2D

func _on_body_entered(body: Node2D) -> void:
	await get_tree().process_frame
	get_tree().reload_current_scene()
