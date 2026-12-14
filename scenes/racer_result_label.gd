extends RichTextLabel

var results_racer_bet_amount: Array[int] = []
var results_racer_placement: Array[int] = []
var results_racer_text: Array[String] = []
var results_racer_money_gained: Array[int] = []

var started_timer: bool = false

@export var timer: Timer

func _physics_process(delta: float) -> void:
	text = ""
	for i in results_racer_text.size():
		if results_racer_money_gained[i] >= 0:
			results_racer_text[i] = str("#", results_racer_placement[i],
			": Bet ", results_racer_bet_amount[i], "$",
			", Won ", results_racer_money_gained[i], "$\n")
		else:
			results_racer_text[i] = str("#", results_racer_placement[i],
			": Bet ", results_racer_bet_amount[i], "$",
			", Lost ", abs(results_racer_money_gained[i]), "$\n")
			
		text += str(results_racer_text[i], "\n")
		
	var could_finish: int = 0
	var actually_finished: int = 0
	for racer in get_tree().get_nodes_in_group("Racer"):
		if racer.bet_amount == 0 or racer.race_finished_check:
			could_finish += 1
		if racer.race_finished_check:
			actually_finished += 1
	
	if !started_timer && could_finish == get_tree().get_nodes_in_group("Racer").size() && actually_finished > 0:
		timer.start()
		started_timer = true

func _on_timer_timeout() -> void:
	if Global.cash_moneys <= 0:
		Global.cash_moneys = 20
		for i in Global.number_of_upgrade.size():
			Global.number_of_upgrade[i] = 0
		get_tree().change_scene_to_file("res://scenes/you_lose.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/upgrade_wheel.tscn")
