extends Area2D

@export var sprite_2d: Sprite2D

func _process(delta: float) -> void:
	global_position = get_global_mouse_position()
