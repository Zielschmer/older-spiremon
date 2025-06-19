extends Node


var queue: Array

#Labels
@onready var ChildPlayer = $CardDictionary
@onready var ChildEnemy = $ActionDictionary

var processing = false
var player_can_pass = true

func _ready():
	SignalBus.card_played.connect(add_to_queue)
	SignalBus.enemy_action.connect(enemy_turn)

func _process(delta: float):
	if queue.size() > 0 and !processing:
		ChildPlayer.action_search(queue.pop_front())
	if queue.size() == 0 and !processing:
		SignalBus.emit_signal("action_queue_free")
	else:
		SignalBus.emit_signal("action_queue_full")

func add_to_queue(card_name, card_user, card_target):
	var new_action = Action.new(card_name, card_user, card_target)
	queue.push_back(new_action)

func enemy_turn(enemy_action):
	ChildEnemy.action_search(enemy_action)
