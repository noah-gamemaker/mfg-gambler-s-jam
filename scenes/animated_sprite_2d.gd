extends AnimatedSprite2D

var prev_frame: int = 0

signal new_frame

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if frame != prev_frame:
		new_frame.emit(frame)
	prev_frame = frame
