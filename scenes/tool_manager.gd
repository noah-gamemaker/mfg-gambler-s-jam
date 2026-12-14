extends Node2D

@onready var nikin_pop_up_something_160353: AudioStreamPlayer = $NikinPopUpSomething160353

@export var carousel_container: CarouselContainer
@export var race_view: Node
@export var cursor: Area2D
@export var track_collision: Area2D
@export var y_sort: Node2D

# Gun tool variables
@export var crosshair_sprite: Texture
@export var cursor_sprite: Texture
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

# Apple tool variables
@export var apple_uses: int = 2
@export var apple_scene: PackedScene

# Barricade tool variables
@export var barricade_uses: int = 1
@export var barricade_scene: PackedScene

# Curse tool variables
@export var curse_uses: int = 1
@export var curse_scene: PackedScene

var current_tool: int = 0

func _physics_process(delta: float) -> void:
	cursor.sprite_2d.texture = cursor_sprite
	cursor.sprite_2d.offset = Vector2(0, 0)
	
	current_tool = Global.tools[carousel_container.get_tool_number()]
	
	#region Gun tool
	if current_tool == 0:
		if Input.is_action_pressed("left click") && gun_uses > 0:
			cursor.sprite_2d.texture = crosshair_sprite
			cursor.sprite_2d.offset = Vector2(-23, -24)
			time_held += delta
			nikin_pop_up_something_160353.pitch_scale = randf_range(0.3, 0.6)
			nikin_pop_up_something_160353.play()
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
			nikin_pop_up_something_160353.pitch_scale = randf_range(0.8, 1.2)
			nikin_pop_up_something_160353.play()
			slowzone_uses -= 1
			var new_slowzone = slowzone_scene.instantiate()
			race_view.add_child(new_slowzone)
			new_slowzone.global_position = get_global_mouse_position()
	#endregion
	
	#region Banana peel tool
	if current_tool == 2:
		if Input.is_action_just_pressed("left click") && banana_uses > 0 && cursor.overlaps_area(track_collision):
			nikin_pop_up_something_160353.pitch_scale = randf_range(0.8, 1.2)
			nikin_pop_up_something_160353.play()
			banana_uses -= 1
			var new_banana = banana_scene.instantiate()
			y_sort.add_child(new_banana)
			new_banana.global_position = get_global_mouse_position()
	#endregion

	#region Apple tool
	if current_tool == 3:
		if Input.is_action_just_pressed("left click") && apple_uses > 0 && cursor.overlaps_area(track_collision):
			nikin_pop_up_something_160353.pitch_scale = randf_range(0.8, 1.2)
			nikin_pop_up_something_160353.play()
			apple_uses -= 1
			var new_apple = apple_scene.instantiate()
			y_sort.add_child(new_apple)
			new_apple.global_position = get_global_mouse_position()
	#endregion

	#region Barricade tool
	if current_tool == 4:
		if Input.is_action_just_pressed("left click") && barricade_uses > 0 && cursor.overlaps_area(track_collision):
			nikin_pop_up_something_160353.pitch_scale = randf_range(0.8, 1.2)
			nikin_pop_up_something_160353.play()
			barricade_uses -= 1
			var new_barricade = barricade_scene.instantiate()
			y_sort.add_child(new_barricade)
			new_barricade.global_position = get_global_mouse_position()
	#endregion

	#region Curse tool
	if current_tool == 5:
		if Input.is_action_just_pressed("left click") && curse_uses > 0 && cursor.overlaps_area(track_collision):
			nikin_pop_up_something_160353.pitch_scale = randf_range(0.8, 1.2)
			nikin_pop_up_something_160353.play()
			curse_uses -= 1
			var new_curse = curse_scene.instantiate()
			race_view.add_child(new_curse)
			new_curse.global_position = get_global_mouse_position()
	#endregion
