extends Node

var cash_moneys: int = 20
var cash_moneys_highscore: int = 20

var racer_colour: Array[Color] = []
var racer_bet_amount: Array[int] = []
var racer_amount: int = 0
var tools: Array[int] = []
var selected_tool: int = 0
var tool_textures: Array[Texture2D] = [
	load("res://assets/sTool1.png"),
	load("res://assets/sTool2.png"),
	load("res://assets/sTool3.png"),
	load("res://assets/sTool4.png"),
	load("res://assets/sTool5.png"),
	load("res://assets/sTool6.png"),
]
var tool_descriptions: Array[String] = [
	"Hold left click to charge up and shoot an exploding grenade\n1 Use",
	"Press left click to spawn a zone that slows down all glorbles in it\n2 Uses",
	"Press left click to spawn a banana peel that can stun a glorble\n3 Uses",
	"Press left click to spawn an apple that can give a speed boost to a glorble\n2 Uses",
	"Press left click to spawn a barrier that blocks off glorbles\n1 Use",
	"Press left click to splash a cursed potion that makes glorbles move in the opposite direction\n1 Use",
]
var upgrade_amount: int = 5
# [Color.YELLOW, Color.BLUE, Color.RED, Color.ORANGE, Color.PURPLE]
var upgrade_desc: Array[String] = [
	"[wave]You got... \n'Your money back!'",
	"[wave]You got... \n'Nothing!'",
	"[wave]You got... \n'Gain twice as many cash moneys from betting!'",
	"[wave]You got... \n'+ 10 cash moneys!'",
	"[wave]You got... \n'+ 20 cash moneys!'"
]

var upgrade_script: Array[Callable] = [
	upgrade_money_back,
	upgrade_nothing,
	upgrade_2X_betting,
	upgrade_a,
	upgrade_b,
]

var number_of_upgrade: Array[int] = [
	0,
	0,
	0,
	0,
	0,
]

func _process(delta: float) -> void:
	if cash_moneys > cash_moneys_highscore:
		cash_moneys_highscore = cash_moneys

func upgrade_money_back() -> void:
	cash_moneys += 8
	number_of_upgrade[0] += 1

func upgrade_nothing() -> void:
	number_of_upgrade[1] += 1

func upgrade_2X_betting() -> void:
	number_of_upgrade[2] += 1

func upgrade_a() -> void:
	cash_moneys += 10
	number_of_upgrade[3] += 1

func upgrade_b() -> void:
	cash_moneys += 20
	number_of_upgrade[4] += 1

func _ready() -> void:
	randomize()
