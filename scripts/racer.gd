extends CharacterBody2D

@export var movement_speed: float = 800.0
@export var movement_target: Node2D
@export var current_waypoint: int = -1

@export var path: Node
@export var navigation_agent_2d: NavigationAgent2D
@export var recalc_timer: Timer

func _ready() -> void:
	recalc_timer.timeout.connect(_on_recalc_timer_timeout)
	
	navigation_agent_2d.path_desired_distance = 4.0
	navigation_agent_2d.target_desired_distance = 4.0
	
	call_deferred("actor_setup")

func _physics_process(delta: float) -> void:
	if navigation_agent_2d.is_navigation_finished():
		current_waypoint += 1
		if current_waypoint >= path.waypoints.size():
			current_waypoint = 0
		_on_recalc_timer_timeout()
	
	var cur_agent_pos = global_position
	var next_path_pos = navigation_agent_2d.get_next_path_position()
	
	look_at(position + velocity)
	
	var target_velocity = cur_agent_pos.direction_to(next_path_pos) * movement_speed
	velocity = lerp(velocity, target_velocity, 1.0 - exp(-3.0 * delta))
	move_and_slide()

func actor_setup() -> void:
	await get_tree().physics_frame
	set_target_position(path.waypoints[current_waypoint].position)

func set_target_position(target_position: Vector2) -> void:
	navigation_agent_2d.target_position = target_position

func _on_recalc_timer_timeout() -> void:
	set_target_position(path.waypoints[current_waypoint].position)
