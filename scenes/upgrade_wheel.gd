extends Node2D

@export var upgrade_desc: PackedScene
@export var color_rect: PackedScene
@export var upgrade_screen: Node2D
@export var continue_button: PackedScene
@export var desc_scene: PackedScene

var spins_left: int = randi_range(1,3)
var spinning: bool = false
var making_speed: bool = false
var rotation_velocity: float = 0.0
var target_rotation_velocity: float
var new_desc: RichTextLabel
var new_color_rect: ColorRect
var new_continue_button: Button
var new_desc_labels: Array[RichTextLabel]
var angle: float = (360/Global.upgrade_amount)

var start_rot_deg: float = 17

func _ready() -> void:
	RaceTheme.stop()
	MenuTheme.play()
	
	rotation_degrees = start_rot_deg
	for i in Global.upgrade_amount:
		var new_desc_label: RichTextLabel = desc_scene.instantiate()
		upgrade_screen.add_child.call_deferred(new_desc_label)
		var anglino = (angle * (i) + angle * (i + 1)) / 2
		new_desc_label.position = Vector2(109.813, 257.5) + Vector2(cos(deg_to_rad(anglino)) * 120, sin(deg_to_rad(anglino)) * 120)
		new_desc_label.text = Global.upgrade_desc[i]
		new_desc_label.z_index = 100
		new_desc_labels.append(new_desc_label)

func _process(delta: float) -> void:
	for i in new_desc_labels.size():
		var anglino = ((angle * (i) + angle * (i + 1)) / 2) + rotation_degrees
		new_desc_labels[i].position = Vector2(109.813, 257.7) + Vector2(cos(deg_to_rad(anglino)) * 120, sin(deg_to_rad(anglino)) * 120)
	
	if spinning:
		if making_speed:
			rotation_velocity = lerp(rotation_velocity, target_rotation_velocity, 1.0 - exp(-4.0 * delta))
			if rotation_velocity > target_rotation_velocity - 0.5:
				making_speed = false
		else:
			rotation_velocity = lerp(rotation_velocity, 0.0, 1.0 - exp(-2.0 * delta))
			if rotation_velocity < 0.0001:
				spinning = false
				while rotation_degrees > 360.0:
					rotation_degrees -= 360.0
	
				
				new_color_rect = color_rect.instantiate()
				upgrade_screen.add_child(new_color_rect)
				
				new_continue_button = continue_button.instantiate()
				upgrade_screen.add_child(new_continue_button)
				new_continue_button.pressed.connect(continue_wheel)
				
				for i in Global.upgrade_amount:
					var param1 = angle * i + start_rot_deg
					var param2 = angle * (i + 1) + start_rot_deg
					var param3 = 0
					if param2 > 360:
						param3 = param2
						while param3 > 360:
							param3 -= 360
					if rotation_degrees > param1 && rotation_degrees < param2 or rotation_degrees > 0 && rotation_degrees < param3:
						new_desc = upgrade_desc.instantiate()
						upgrade_screen.add_child(new_desc)
						new_desc.position += Vector2(480, 270)
						new_desc.text = Global.upgrade_desc[-i]
						Global.upgrade_script[-i].call()
		rotation += rotation_velocity

func _draw() -> void:
	var angle: float = 360/Global.upgrade_amount
	var colors: Array[Color] = [Color.YELLOW, Color.BLUE, Color.RED, Color.ORANGE, Color.PURPLE]
	draw_circle(Vector2.ZERO, 185, Color.BLACK, true, 370, false)
	draw_circle(Vector2.ZERO, 180, Color.WHITE, true, 360, false)
	for i in Global.upgrade_amount:
		draw_arc(Vector2.ZERO, 75, deg_to_rad(angle*i), deg_to_rad((angle) * (i + 1)), 50, colors[i], 150)
	
	for i in Global.upgrade_amount:
		draw_line(Vector2.ZERO, Vector2(cos(deg_to_rad(angle * i)) * 150, sin(deg_to_rad(angle * i)) * 150), Color.BLACK, 5)
	draw_circle(Vector2.ZERO, 150, Color.BLACK, false, 5, false)
	
func _on_button_pressed() -> void:
	if Global.cash_moneys >= 8 && spins_left > 0:
		if !spinning:
			spins_left -= 1
			Global.cash_moneys -= 8
			spinning = true
			making_speed = true
			target_rotation_velocity = randf_range(1.0, 1.5)

func continue_wheel() -> void:
	new_color_rect.queue_free()
	new_desc.queue_free()
	new_continue_button.queue_free()
