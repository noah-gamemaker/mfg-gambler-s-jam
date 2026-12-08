extends Node

@export var cash_moneys: int = 0
@export var is_race_finished: bool = false

func _ready() -> void:
	randomize()
