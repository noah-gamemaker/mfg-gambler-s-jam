extends Control

@export var h_box_container: HBoxContainer

func _ready() -> void:
	Global.tools = []
	
	var used_already: Array[int] = []
	for i in 3:
		var _continue: int = 0# 1 = true, -1 = false, 0 = undefined
		var value: int
		
		while _continue != 1:
			_continue = 0
			value = randi_range(0, Global.tool_descriptions.size()-1)
			for _i in used_already.size():
				if value == used_already[_i]:
					_continue = -1
			if _continue == 0:
				_continue = 1
		Global.tools.append(value)
		used_already.append(value)
	
	var i: int = 0
	for child in h_box_container.get_children():
		child.tool_number = Global.tools[i]
		i += 1
		child.tool_ready()
