extends Sprite2D


@onready var Parent = $"../.."
@onready var ChildLabel = $"ShieldLabel"

func update() -> void:
	ChildLabel.text = "%d" % Parent.selected_partner.shield
