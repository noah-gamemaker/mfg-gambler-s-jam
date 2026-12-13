extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Racer"):
		body.speed_boost = 2.0
		queue_free()
