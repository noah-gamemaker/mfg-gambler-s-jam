extends Node2D

@export var carousel_container: CarouselContainer
@export var race_view: Node
@export var cursor: Area2D
@export var track_collision: Area2D

# Gun tool variables
@export var gun_uses: int = 1
@export var time_to_hold: float = 1.0
var time_held: float = 0.0
@export var explosion_scene: PackedScene


# Slow zone tool variables
@export var slowzone_uses: int = 2
@export var slowzone_scene: PackedScene


# Banana peel tool variables
@export var banana_uses: int = 3
@export var banana_scene: PackedScene

var current_tool: int = 0

func _physics_process(delta: float) -> void:
	current_tool = Global.tools[carousel_container.get_tool_number()]
	
	#region Gun tool
	if current_tool == 0:
		if Input.is_action_pressed("left click") && gun_uses > 0:
			time_held += delta
		else:
			time_held = 0.0
		
		if time_held >= time_to_hold:
			gun_uses -= 1
			time_held = 0.0
			var new_explo = explosion_scene.instantiate()
			race_view.add_child(new_explo)
			new_explo.global_position = get_global_mouse_position()
	#endregion
	
	#region Slow zone tool
	if current_tool == 1:
		if Input.is_action_just_pressed("left click") && slowzone_uses > 0 && cursor.overlaps_area(track_collision):
			slowzone_uses -= 1
			var new_slowzone = slowzone_scene.instantiate()
			race_view.add_child(new_slowzone)
			new_slowzone.global_position = get_global_mouse_position()
	#endregion
	
	#region Banana peel tool
	if current_tool == 2:
		if Input.is_action_just_pressed("left click") && banana_uses > 0 && cursor.overlaps_area(track_collision):
			banana_uses -= 1
			var new_banana = banana_scene.instantiate()
			race_view.add_child(new_banana)
			new_banana.global_position = get_global_mouse_position()
	#endregion
