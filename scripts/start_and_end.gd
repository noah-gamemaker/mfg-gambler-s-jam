extends Area2D

@onready var race_view: Node = $"../../.."
@export var racer_scene: PackedScene
@onready var track_1: Node2D = $"../.."
@export var racer_amount: int = 16

func _ready() -> void:
	for i in racer_amount:
		var new_racer: CharacterBody2D = racer_scene.instantiate()
		new_racer.global_position = global_position
		race_view.add_child.call_deferred(new_racer)
		new_racer.track = track_1
		#new_racer.movement_speed = randf_range(30.0, 120.0)

func _on_body_entered(body: Node2D):
	if body.is_in_group("Racer"):
		body.next_waypoint(self)
