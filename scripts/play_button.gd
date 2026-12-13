extends Button

func _on_pressed() -> void:
	Click.play()
	get_tree().change_scene_to_file("res://scenes/tools_preview.tscn")
