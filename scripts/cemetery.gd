extends Node



@onready var Deck = $"../Deck"
@onready var ChildLabel = $"CemeteryLabel"

var cards: Array[CardData] = []

func add_card(card_data: CardData):
	cards.append(card_data)
	ChildLabel.text = str(cards.size())

func clear():
	cards.clear()
	ChildLabel.text = str(cards.size())

func reshuffle_cemetery_into_deck():
	if cards.size() > 0:
		cards.shuffle()
		for card_data in cards:
			Deck.add_card(card_data)
		clear()
