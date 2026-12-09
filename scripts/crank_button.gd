extends Button

@export var carousel_container: CarouselContainer


func _on_pressed() -> void:
	Global.racer_bet_amount[carousel_container.selected_index] += 1
	Global.racer_bet_amount[carousel_container.selected_index] = clamp(Global.racer_bet_amount[carousel_container.selected_index], 0, 11)
