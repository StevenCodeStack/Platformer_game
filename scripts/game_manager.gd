extends Node
var score = 0
var total_coins = 0
@onready var game_manager: Node = $"."
@onready var label: Label = $"../GUI/Score"
@onready var label2: Label = $"../GUI/Victory"

func _ready() -> void:
	var coins = get_tree().get_nodes_in_group("coins")
	total_coins = coins.size()
	label.text = "0/" + str(total_coins)

func add_coin():
	score += 1
	label.text = str(score) + "/" + str(total_coins)
	if score == total_coins:
		label2.visible = true
		
