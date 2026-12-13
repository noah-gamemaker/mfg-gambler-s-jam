extends Node2D

@export var waypoints: Array[Area2D]

@export var path: Node

func _ready() -> void:
	MenuTheme.stop()
	RaceTheme.play()
	
	for child in path.get_children():
		waypoints.append(child)
