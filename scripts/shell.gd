extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	Game.score += 1
	queue_free()
