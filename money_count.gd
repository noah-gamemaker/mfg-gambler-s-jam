extends RichTextLabel

func _process(delta: float) -> void:
	text = str("[wave]", Global.cash_moneys, "$")
