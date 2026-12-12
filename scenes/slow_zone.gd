extends Area2D

var time_left: float = 2.5

func _physics_process(delta: float) -> void:
	time_left -= delta
	if time_left <= 0.0:
		queue_free()
	
	var bodies = get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("Racer"):
			if body.movement_speed > 30.0:
				body.movement_speed = lerp(body.movement_speed, 30.0, 1.0 - exp(-20.0 * delta))
