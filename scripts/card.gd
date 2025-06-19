extends Control


var target
var type: CardData.CardType
var user_type

func set_card_data(card_data: CardData):
	$CardArea/NameLabel.text = card_data.name
	$CardArea/CostLabel.text = str(card_data.cost)
	$CardArea/DescriptionLabel.text = card_data.description
	$CardArea/CardImage.texture = card_data.image
	target = card_data.target
	type = card_data.type

func return_position():
	$CardArea.position = Vector2(0,0)
