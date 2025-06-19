extends Control


var cards: Array[CardData] = []

@onready var card_scene = preload("res://scenes/Card.tscn")
@onready var deck = $"../Deck"
@onready var cemetery = $"../Cemetery"

func _ready() -> void:
	SignalBus.remove_from_hand.connect(remove_card)

func add_card(card_data: CardData):
	cards.append(card_data)
	var card = card_scene.instantiate()
	card.set_card_data(card_data)
	add_child(card)

func remove_card(card_name, card_id):
	for card in cards:
		if card.name == card_name:
			cemetery.add_card(card)
			cards.erase(card)
			break
	for child in get_children():
		if child.get_instance_id() == card_id:
			child.free()
			update_card_spacing()

func clear():
	cards.clear()
	for child in get_children():
		child.free()

func update_card_spacing():
	var card_count = self.get_child_count()
	if card_count <= 1:
		set("theme_override_constants/separation", 0)
		return

	var container_width = self.size.x
	var card_width = 150
	var total_card_width = card_width * (card_count + 1)
	var available_space = container_width - total_card_width

	var separation = available_space / card_count
	separation = min(separation, 30)

	set("theme_override_constants/separation", separation)
