extends RichTextLabel

@export var carousel_container: CarouselContainer

func _process(delta: float) -> void:
	text = str("[wave]", Global.racer_bet_amount[carousel_container.selected_index], "$ Bet")
