extends Area2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sound: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _on_body_entered(_body: Node2D) -> void:
	sound.pitch_scale = randf_range(0.9, 1.2)
	sound.play()
	
	
	Game.level_score += 1
	Game.score_changed.emit()
	
	sprite.hide()
	collision_shape.hide()
	
	await sound.finished
	queue_free()
