extends Button

@export var carousel_container: CarouselContainer


func _on_pressed() -> void:
	carousel_container._right()
