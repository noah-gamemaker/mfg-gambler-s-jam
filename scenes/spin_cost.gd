extends RichTextLabel

func _process(delta: float) -> void:
	if Global.cash_moneys <= 8:
		modulate = Color(0.78, 0.078, 0.145)
	else:
		modulate = Color(0.0, 0.514, 0.039)
