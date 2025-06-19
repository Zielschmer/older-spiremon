extends Button


@onready var Hand = $"../Hand"
@onready var Cemetery = $"../Cemetery"

var is_queue_empty = true
var player_pass = false
var cancel = false

func _ready() -> void:
	SignalBus.action_queue_free.connect(queue_empty)
	SignalBus.action_queue_full.connect(queue_full)
	SignalBus.card_target.connect(mode_change)

func _process(delta: float) -> void:
	if player_pass:
		if is_queue_empty:
			SignalBus.emit_signal("pass_turn")
			SignalBus.emit_signal("mp_change")
			player_pass = false

func _on_pressed() -> void:
	if !cancel:
		visible = false
		for card_data in Hand.cards:
			Cemetery.add_card(card_data)
		Hand.clear()
		Hand.update_card_spacing()
		player_pass = true
	else:
		SignalBus.emit_signal("card_target", false)

func queue_empty():
	is_queue_empty = true

func queue_full():
	is_queue_empty = false

func mode_change():
	if !cancel:
		cancel = true
		text = "Cancel"
	else:
		cancel = false
		text = "End Turn"
