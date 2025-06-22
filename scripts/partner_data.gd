extends Resource
class_name PartnerData

enum PartnerType {
	COOL,
	CUTE
}

@export var hp: int
@export var mp: int
@export var attack: int
@export var defense: int
@export var magic: int
@export var type: CardData.CardType
@export var image: SpriteFrames
@export var partner_type: PartnerType
