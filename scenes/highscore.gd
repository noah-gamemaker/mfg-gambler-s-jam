extends RichTextLabel

func _process(delta: float) -> void:
	text = str("[wave]HI-SCORE: ", Global.cash_moneys_highscore,"$")
