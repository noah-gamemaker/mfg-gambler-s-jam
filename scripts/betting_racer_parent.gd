extends Control

@export var betting_racer_array: Array[AnimatedSprite2D] = []
@export var betting_racer_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.racer_amount = 8
	Global.racer_bet_amount.clear()
	Global.racer_colour.clear()
	
	for i in Global.racer_amount:
		Global.racer_bet_amount.append(0)
		Global.racer_colour.append(Color(randf_range(0.0, 1.0), randf_range(0.0, 1.0), randf_range(0.0, 1.0), 1.0))
		var new_betting_racer: AnimatedSprite2D = betting_racer_scene.instantiate()
		new_betting_racer.self_modulate = Global.racer_colour[i]
		add_child(new_betting_racer)
		betting_racer_array.append(new_betting_racer)
