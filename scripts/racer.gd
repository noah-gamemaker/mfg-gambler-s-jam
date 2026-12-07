extends CharacterBody2D

@export var movement_speed: float = 800.0
@export var clamp_distance: float = 200.0
@export var clamp_distance_increase: float = 20.0

@export var current_waypoint: int = 0

@export var animated_sprite_2d: AnimatedSprite2D
@export var path: Node
@export var navigation_agent_2d: NavigationAgent2D
@export var recalc_timer: Timer

var target_position_mod: Vector2 = Vector2.ZERO:
	set = set_target_position_mod

func set_target_position_mod(value: Vector2) -> void:
	target_position_mod.x = clamp(value.x, -clamp_distance/2, clamp_distance/2)
	target_position_mod.y = clamp(value.y, -clamp_distance/2, clamp_distance/2)

func _ready() -> void:
	recalc_timer.timeout.connect(_on_recalc_timer_timeout)
	
	navigation_agent_2d.path_desired_distance = 4.0
	navigation_agent_2d.target_desired_distance = 4.0
	
	call_deferred("actor_setup")

func _physics_process(delta: float) -> void:
	var next_path_pos = navigation_agent_2d.get_next_path_position()
	
	target_position_mod.x += randf_range(-clamp_distance_increase/2, clamp_distance_increase/2)
	target_position_mod.y += randf_range(-clamp_distance_increase/2, clamp_distance_increase/2)
	
	animated_sprite_2d.flip_h = velocity.x < 0.0
	
	var target_velocity = global_position.direction_to(next_path_pos) * movement_speed
	velocity = lerp(velocity, target_velocity, 1.0 - exp(-3.0 * delta))
	move_and_slide()

func actor_setup() -> void:
	await get_tree().physics_frame
	set_target_position(path.waypoints[current_waypoint].position)

func set_target_position(target_position: Vector2) -> void:
	navigation_agent_2d.target_position = target_position

func _on_recalc_timer_timeout() -> void:
	set_target_position(path.waypoints[current_waypoint].position+target_position_mod)

func next_waypoint(waypoint: Area2D) -> void:
	if waypoint == path.waypoints[current_waypoint]:
		current_waypoint += 1
		if current_waypoint >= path.waypoints.size():
			current_waypoint = 0
		_on_recalc_timer_timeout()
