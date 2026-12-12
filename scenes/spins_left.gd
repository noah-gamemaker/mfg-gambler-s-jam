extends RichTextLabel

@export var upgrade_wheel: Node2D

func _process(delta: float) -> void:
	text = str("[wave]", upgrade_wheel.spins_left," spins left")
