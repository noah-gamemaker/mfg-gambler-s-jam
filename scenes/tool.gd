extends Sprite2D

@export var tool_number: int


func _ready() -> void:
	texture = Global.tool_textures[Global.tools[tool_number]]
	
