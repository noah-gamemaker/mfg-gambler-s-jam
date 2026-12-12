extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Racer"):
		body.stun = 1.2
		queue_free()
