extends RichTextLabel

func _physics_process(delta: float) -> void:
	text = str("[wave]", Global.cash_moneys, "$")
