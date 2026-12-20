extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	Game.level_score += 1
	Game.score_changed.emit()
	queue_free()
