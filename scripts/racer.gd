extends CharacterBody2D

@export var movement_speed: float = randf_range(30.0, 120.0)
@export var clamp_distance: float = 300.0
@export var clamp_distance_increase: float = 70.0

@export var current_waypoint: int = 1
var track: Node
@export var animated_sprite_2d: AnimatedSprite2D
@export var outline: AnimatedSprite2D
@export var navigation_agent_2d: NavigationAgent2D
@export var recalc_timer: Timer
@export var bet_amount_label: RichTextLabel
@onready var racer_result_label: RichTextLabel = get_node("/root/RaceView/RacerResultLabel")

@onready var footstep_1: AudioStreamPlayer = $Footstep1
@onready var footstep_2: AudioStreamPlayer = $Footstep2
@onready var footstep_3: AudioStreamPlayer = $Footstep3
@onready var footstep_4: AudioStreamPlayer = $Footstep4

@onready var glorble_noise_1: AudioStreamPlayer = $GlorbleNoise1
@onready var glorble_noise_2: AudioStreamPlayer = $GlorbleNoise2
@onready var glorble_noise_3: AudioStreamPlayer = $GlorbleNoise3
@onready var glorble_noise_4: AudioStreamPlayer = $GlorbleNoise4
@onready var glorble_noise_5: AudioStreamPlayer = $GlorbleNoise5

@onready var glorble_win_1: AudioStreamPlayer = $GlorbleWin1
@onready var glorble_win_2: AudioStreamPlayer = $GlorbleWin2
@onready var glorble_win_3: AudioStreamPlayer = $GlorbleWin3

var noise_timer: float = randf_range(0.0, 16.0)

var bet_amount: int = 0
var colour: Color = Color.WHITE
var race_finished_check: bool = false
var stun: float = 0.0
var speed_boost: float = 0.0
var reverse_movement: float = 0.0

var waypoints_got: Array[Area2D] = []

var target_position_mod: Vector2 = Vector2.ZERO:
	set = set_target_position_mod

func set_target_position_mod(value: Vector2) -> void:
	target_position_mod.x = clamp(value.x, -clamp_distance/2, clamp_distance/2)
	target_position_mod.y = clamp(value.y, -clamp_distance/2, clamp_distance/2)

func _ready() -> void:
	animated_sprite_2d.modulate = colour
	if bet_amount > 0:
		outline.modulate = Color.WHITE
		bet_amount_label.text = str("[wave]", bet_amount, "$")
	else:
		outline.modulate = Color.BLACK
		bet_amount_label.queue_free()
	
	recalc_timer.timeout.connect(_on_recalc_timer_timeout)
	
	navigation_agent_2d.path_desired_distance = 4.0
	navigation_agent_2d.target_desired_distance = 4.0
	
	call_deferred("actor_setup")

func _physics_process(delta: float) -> void:
	stun -= delta
	speed_boost -= delta
	var reverse_movement_prev = reverse_movement
	reverse_movement -= delta
	noise_timer -= delta
	
	if reverse_movement_prev > 0.0 && reverse_movement <= 0.0:
		current_waypoint += 1
	
	if noise_timer <= 0.0:
		noise_timer = randf_range(5.0, 16.0)
		var noise: int = randi_range(1, 5)
		if noise == 1:
			glorble_noise_1.pitch_scale = randf_range(0.8, 1.2)
			glorble_noise_1.play()
		if noise == 2:
			glorble_noise_2.pitch_scale = randf_range(0.8, 1.2)
			glorble_noise_2.play()
		if noise == 3:
			glorble_noise_3.pitch_scale = randf_range(0.8, 1.2)
			glorble_noise_3.play()
		if noise == 4:
			glorble_noise_4.pitch_scale = randf_range(0.8, 1.2)
			glorble_noise_4.play()
		if noise == 5:
			glorble_noise_5.pitch_scale = randf_range(0.8, 1.2)
			glorble_noise_5.play()
	
	if speed_boost <= 0.0:
		movement_speed += randf_range(-5, 5)
		movement_speed = clamp(movement_speed, 30.0, 120.0)
	else:
		movement_speed += randf_range(-1, 7)
		movement_speed = clamp(movement_speed, 60.0, 190.0)
	
	var anim_speed: float = movement_speed/60
	
	if stun > 0.0:
		anim_speed = 0
	
	outline.play("walk", anim_speed)
	animated_sprite_2d.play("walk", anim_speed)
	outline.frame = animated_sprite_2d.frame
	
	if animated_sprite_2d.frame_changed:
		if animated_sprite_2d.frame == 1 or animated_sprite_2d.frame == 5:
			var footstep: int = randi_range(1, 4)
			if footstep == 1:
				footstep_1.pitch_scale = randf_range(1.5, 2)
				footstep_1.play()
			if footstep == 2:
				footstep_2.pitch_scale = randf_range(1.5, 2)
				footstep_2.play()
			if footstep == 3:
				footstep_3.pitch_scale = randf_range(1.5, 2)
				footstep_3.play()
			if footstep == 4:
				footstep_4.pitch_scale = randf_range(1.5, 2)
				footstep_4.play()
	
	var next_path_pos = navigation_agent_2d.get_next_path_position()
	
	target_position_mod.x += randf_range(-clamp_distance_increase/2, clamp_distance_increase/2)
	target_position_mod.y += randf_range(-clamp_distance_increase/2, clamp_distance_increase/2)
	
	outline.flip_h = velocity.x < 0.0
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
	var unique_waypoint: bool = true
	for i in waypoints_got.size():
		if waypoint == waypoints_got[i]:
			unique_waypoint = false
	
	if unique_waypoint:
		waypoints_got.append(waypoint)
	if waypoint == track.waypoints[current_waypoint]:
		if waypoint.is_in_group("Finish Waypoint") && !race_finished_check && waypoints_got.size() == 7:
			race_finished()
		else:
			if reverse_movement <= 0.0:
				current_waypoint += 1
				if current_waypoint >= track.waypoints.size():
					current_waypoint = 0
				_on_recalc_timer_timeout()
			else:
				current_waypoint -= 1
				if current_waypoint >= track.waypoints.size():
					current_waypoint = 0
				_on_recalc_timer_timeout()


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	if stun <= 0.0:
		move_and_slide()

func race_finished() -> void:
	var noise: int = randi_range(1, 3)
	if noise == 1:
		glorble_win_1.pitch_scale = randf_range(0.8, 1.2)
		glorble_win_1.play()
	if noise == 2:
		glorble_win_2.pitch_scale = randf_range(0.8, 1.2)
		glorble_win_2.play()
	if noise == 3:
		glorble_win_3.pitch_scale = randf_range(0.8, 1.2)
		glorble_win_3.play()
	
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
