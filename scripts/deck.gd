extends Node


var cards: Array[CardData] = []

@onready var Cemetery = $"../Cemetery"
@onready var ChildLabel = $"DeckLabel"

func _ready():
	for i in range(5):
		add_card(preload("res://cards/card_attack.tres"))
		add_card(preload("res://cards/card_shield.tres"))
	for i in range(3):
		add_card(preload("res://cards/cute_card_wink.tres"))
		add_card(preload("res://cards/cool_card_bash.tres"))
	for i in range(2):
		add_card(preload("res://cards/card_draw.tres"))
		add_card(preload("res://cards/card_inversion.tres"))
	cards.shuffle()

func add_card(card_data: CardData):
	cards.append(card_data)
	ChildLabel.text = str(cards.size())

func draw_card() -> CardData:
	if cards.size() == 0:
		Cemetery.reshuffle_cemetery_into_deck()
	if cards.size() > 0:
		ChildLabel.text = str(cards.size()-1)
		return cards.pop_front()
	return null
