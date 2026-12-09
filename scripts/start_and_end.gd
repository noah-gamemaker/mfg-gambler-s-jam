extends Area2D

@export var racer_scene: PackedScene
@export var track_1: Node2D
@onready var y_sort: Node2D = $"../../../YSort"

func _ready() -> void:
	for i in Global.racer_amount:
		var new_racer: CharacterBody2D = racer_scene.instantiate()
		new_racer.global_position = global_position
		y_sort.add_child.call_deferred(new_racer)
		new_racer.track = track_1
		new_racer.colour = Global.racer_colour[i]
		new_racer.bet_amount = Global.racer_bet_amount[i]

func _on_body_entered(body: Node2D):
	if body.is_in_group("Racer"):
		body.next_waypoint(self)
