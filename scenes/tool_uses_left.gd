extends RichTextLabel

@export var tool_manager: Node2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "[wave]"
	
	if tool_manager.current_tool == 0:
		for i in tool_manager.gun_uses:
			text += "I"
	
	if tool_manager.current_tool == 1:
		for i in tool_manager.slowzone_uses:
			text += "I"
	
	if tool_manager.current_tool == 2:
		for i in tool_manager.banana_uses:
			text += "I"
