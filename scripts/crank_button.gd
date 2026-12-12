extends Button

@export var carousel_container: CarouselContainer


func _on_pressed() -> void:
	if Global.cash_moneys >= 1:
		var bet_prev: int = Global.racer_bet_amount[carousel_container.selected_index]
		Global.racer_bet_amount[carousel_container.selected_index] += 1
		Global.racer_bet_amount[carousel_container.selected_index] = clamp(Global.racer_bet_amount[carousel_container.selected_index], 0, 11)
		Global.cash_moneys += bet_prev - Global.racer_bet_amount[carousel_container.selected_index]
