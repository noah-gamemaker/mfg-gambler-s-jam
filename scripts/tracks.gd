extends Node2D

@export var waypoints: Array[Marker2D]

@export var path: Node

func _ready() -> void:
	for child in path.get_children():
		waypoints.append(child)
