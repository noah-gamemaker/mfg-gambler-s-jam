extends StaticBody2D

var time_left: float = 2.5

func _physics_process(delta: float) -> void:
	time_left -= delta
	if time_left <= 0.0:
		queue_free()
