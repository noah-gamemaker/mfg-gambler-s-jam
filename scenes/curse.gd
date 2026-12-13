extends Area2D

@export var animated_sprite_2d: AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var bodies = get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("Racer"):
			if body.reverse_movement <= 0.0:
				body.current_waypoint -= 1
				body.reverse_movement = 3.0
	
	if !animated_sprite_2d.is_playing():
		queue_free()
