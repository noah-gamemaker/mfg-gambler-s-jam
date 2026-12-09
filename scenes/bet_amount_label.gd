extends RichTextLabel

func _process(delta: float) -> void:
	var value: int = get_parent().bet_amount
	if value > 0:
		text = str("[wave]", get_parent().bet_amount, "$")
	else:
		text = ""
