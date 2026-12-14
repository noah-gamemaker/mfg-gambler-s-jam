extends AnimatedSprite2D

@export var animated_sprite_2d: AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.new_frame.connect(new_frame)

func new_frame(next_frame: int) -> void:
	frame = next_frame
