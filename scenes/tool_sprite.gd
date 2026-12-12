extends Sprite2D

@export var area: Area2D
@export var description_label: RichTextLabel
var tool_number: int

var smoothness: float = 10.0

var hover: bool = false

func _ready() -> void:
	Area2D
	area.mouse_entered.connect(func(): hover = true)
	area.mouse_exited.connect(func(): hover = false)

func tool_ready() -> void:
	texture = Global.tool_textures[Global.tools[tool_number]]
	

func _process(delta: float) -> void:
	if hover:
		scale.x = lerp(scale.x, 1.5, 1.0 - exp(-smoothness * delta))
		scale.y = lerp(scale.y, 1.5, 1.0 - exp(-smoothness * delta))
		description_label.text = str("[wave]", Global.tool_descriptions[Global.tools[tool_number]])
	else:
		scale.x = lerp(scale.x, 1.0, 1.0 - exp(-smoothness * delta))
		scale.y = lerp(scale.y, 1.0, 1.0 - exp(-smoothness * delta))
		description_label.text = ""
