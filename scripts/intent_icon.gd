extends TextureRect


#Labels
@onready var Parent = $".."
@onready var ChildLabel = $IntentLabel

func _ready() -> void:
	texture = load("res://sprites/intent_%s.png" % Parent.next_action)
	ChildLabel.text = str(Parent.action_value)
