extends Node

var cash_moneys: int = 0
var is_race_finished: bool = false

var racer_colour: Array[Color] = []
var racer_bet_amount: Array[int] = []
var racer_amount: int = 0

func _ready() -> void:
	randomize()
