extends Node

@export var waypoints: Array[Marker2D]

func _ready() -> void:
	for child in get_children():
		waypoints.append(child)
	print(waypoints)
	
