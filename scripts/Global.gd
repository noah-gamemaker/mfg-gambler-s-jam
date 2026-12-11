extends Node

var cash_moneys: int = 20

var racer_colour: Array[Color] = []
var racer_bet_amount: Array[int] = []
var racer_amount: int = 0
var tools: Array[int] = []
var selected_tool: int = 0
var tool_textures: Array[Texture2D] = [
	load("res://assets/sTool1.png"),
	load("res://assets/sTool2.png"),
	load("res://assets/sTool3.png"),
]
var tool_descriptions: Array[String] = [
	"Hold left click to charge up and shoot a bullet at the crosshair",
	"Press left click to spawn a zone that makes all glorbles in it have 50% speed reduction",
	"Press left click to spawn a banana peel that can stun a glorble",
]

func _ready() -> void:
	randomize()
