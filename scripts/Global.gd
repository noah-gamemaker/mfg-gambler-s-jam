extends Node

var cash_moneys: int = 20

var racer_colour: Array[Color] = []
var racer_bet_amount: Array[int] = []
var racer_amount: int = 0

func _ready() -> void:
	randomize()
