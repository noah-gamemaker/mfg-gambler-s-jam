extends Node2D

@export var upgrade_desc: PackedScene
@export var color_rect: PackedScene
@export var upgrade_screen: Node2D
@export var continue_button: PackedScene

var spins_left: int = randi_range(1,3)
var spinning: bool = false
var making_speed: bool = false
var rotation_velocity: float = 0.0
var target_rotation_velocity: float
var new_desc: RichTextLabel
var new_color_rect: ColorRect
var new_continue_button: Button

func _process(delta: float) -> void:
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
				print(rotation_degrees)
				
				new_color_rect = color_rect.instantiate()
				upgrade_screen.add_child(new_color_rect)
				
				new_continue_button = continue_button.instantiate()
				upgrade_screen.add_child(new_continue_button)
				new_continue_button.pressed.connect(continue_wheel)
				
				var angle: float = 360/Global.upgrade_amount
				for i in Global.upgrade_amount:
					if rotation_degrees == clamp(rotation_degrees, angle * i, angle * (i + 1)):
						new_desc = upgrade_desc.instantiate()
						upgrade_screen.add_child(new_desc)
						new_desc.position += Vector2(480, 270)
						new_desc.text = Global.upgrade_desc[i]
						Global.upgrade_script[i].call()
		rotation += rotation_velocity

func _draw() -> void:
	var angle: float = 360/Global.upgrade_amount
	var colors: Array[Color] = [Color.YELLOW, Color.BLUE, Color.RED, Color.ORANGE, Color.PURPLE]
	draw_circle(Vector2.ZERO, 180, Color.WHITE, true, 360, false)
	for i in Global.upgrade_amount:
		draw_arc(Vector2.ZERO, 75, deg_to_rad(angle*i), deg_to_rad((angle + 1) * (i + 1)), 50, colors[i], 150)
	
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
