extends CharacterBody2D

@export var movement_speed: float = randf_range(30.0, 120.0)
@export var clamp_distance: float = 300.0
@export var clamp_distance_increase: float = 70.0

@export var current_waypoint: int = 1
var track: Node
@export var animated_sprite_2d: AnimatedSprite2D
@export var navigation_agent_2d: NavigationAgent2D
@export var recalc_timer: Timer
@export var bet_amount_label: RichTextLabel
@onready var racer_result_label: RichTextLabel = get_node("/root/RaceView/RacerResultLabel")

var bet_amount: int = 0
var colour: Color = Color.WHITE
var race_finished_check: bool = false
var stun: float = 0.0

var target_position_mod: Vector2 = Vector2.ZERO:
	set = set_target_position_mod

func set_target_position_mod(value: Vector2) -> void:
	target_position_mod.x = clamp(value.x, -clamp_distance/2, clamp_distance/2)
	target_position_mod.y = clamp(value.y, -clamp_distance/2, clamp_distance/2)

func _ready() -> void:
	animated_sprite_2d.modulate = colour
	if bet_amount > 0:
		bet_amount_label.text = str("[wave]", bet_amount, "$")
	else:
		bet_amount_label.queue_free()
	
	recalc_timer.timeout.connect(_on_recalc_timer_timeout)
	
	navigation_agent_2d.path_desired_distance = 4.0
	navigation_agent_2d.target_desired_distance = 4.0
	
	call_deferred("actor_setup")

func _physics_process(delta: float) -> void:
	stun -= delta
	
	movement_speed += randf_range(-5, 5)
	movement_speed = clamp(movement_speed, 30.0, 120.0)
	
	var anim_speed: float = movement_speed/60
	
	if stun > 0.0:
		anim_speed = 0
	
	animated_sprite_2d.play("walk", anim_speed)
	
	var next_path_pos = navigation_agent_2d.get_next_path_position()
	
	target_position_mod.x += randf_range(-clamp_distance_increase/2, clamp_distance_increase/2)
	target_position_mod.y += randf_range(-clamp_distance_increase/2, clamp_distance_increase/2)
	
	animated_sprite_2d.flip_h = velocity.x < 0.0
	
	var target_velocity = global_position.direction_to(next_path_pos) * movement_speed
	var intended_velocity = lerp(velocity, target_velocity, 1.0 - exp(-3.0 * delta))
	navigation_agent_2d.set_velocity(intended_velocity)

func actor_setup() -> void:
	await get_tree().physics_frame
	set_target_position(track.waypoints[current_waypoint].position)

func set_target_position(target_position: Vector2) -> void:
	navigation_agent_2d.target_position = target_position

func _on_recalc_timer_timeout() -> void:
	set_target_position(track.waypoints[current_waypoint].position+target_position_mod)

func next_waypoint(waypoint: Area2D) -> void:
	if waypoint == track.waypoints[current_waypoint]:
		if waypoint.is_in_group("Finish Waypoint") && !race_finished_check:
			race_finished()
		else:
			current_waypoint += 1
			if current_waypoint >= track.waypoints.size():
				current_waypoint = 0
			_on_recalc_timer_timeout()


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	if stun <= 0.0:
		move_and_slide()

func race_finished() -> void:
	race_finished_check = true
	
	var placement_result_table: Array[float] = [
		2.0,
		1.5,
		1.0,
		0.5,
		0.0,
		0.0,
		0.0,
		0.0,
	]
	
	racer_result_label.results_racer_bet_amount.append(bet_amount)
	var racer_placement: int = racer_result_label.results_racer_placement.size()+1
	racer_result_label.results_racer_placement.append(racer_placement)
	racer_result_label.results_racer_text.append("test")
	racer_result_label.results_racer_money_gained.append(ceil(bet_amount * placement_result_table[racer_placement-1] * (Global.number_of_upgrade[2]+1)))
	Global.cash_moneys += ceil(bet_amount * placement_result_table[racer_placement-1] * (Global.number_of_upgrade[2]+1))
