extends Resource
class_name CardData

enum CardType {GRAY, COOL, CUTE, FUNNY}

@export var name: String
@export var cost: int
@export var description: String
@export var target: int
@export var type: CardType
@export var image: Texture2D
