extends Control


@onready var Hand = $"Hand"
@onready var Deck = $"Deck"
@onready var Cemetery = $"Cemetery"
@onready var EndButton = $EndTurnButton

@onready var attack_cursor = preload("res://sprites/attack_cursor.png")
@onready var support_cursor = preload("res://sprites/support_cursor.png")

var cancellable = false

func _ready() -> void:
	SignalBus.emit_signal("join_fight", self)
	SignalBus.draw_card.connect(draw_cards)
	
	SignalBus.target_ally.connect(target_ally)
	SignalBus.target_enemy_front.connect(target_enemy)
	SignalBus.target_any_enemy.connect(target_enemy)
	SignalBus.target_enemy_back.connect(target_enemy)
	SignalBus.card_target.connect(target_over)

func start_turn():
	SignalBus.emit_signal("player_turn")
	await draw_cards(6)
	EndButton.visible = true
	SignalBus.emit_signal("full_update")

func draw_cards(amount):
	var cards_to_draw = amount
	for i in range(cards_to_draw):
		Hand.add_card(Deck.draw_card())
		Hand.update_card_spacing()

func target_ally():
	Input.set_custom_mouse_cursor(support_cursor)
	freeze_controls()
	cancellable = true
	
func target_enemy():
	Input.set_custom_mouse_cursor(attack_cursor)
	freeze_controls()
	cancellable = true

func target_over(_irrelevant):
	Input.set_custom_mouse_cursor(null)
	unfreeze_controls()
	cancellable = false

func freeze_controls():
	for child in Hand.get_children():
		child.mouse_filter = Control.MOUSE_FILTER_IGNORE
	EndButton.mode_change()

func unfreeze_controls():
	for child in Hand.get_children():
		child.mouse_filter = Control.MOUSE_FILTER_STOP
	EndButton.mode_change()

func _input(event):
	if event is InputEventMouseButton and cancellable:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			SignalBus.emit_signal("card_target", false)
			Input.set_custom_mouse_cursor(null)
			cancellable = false
