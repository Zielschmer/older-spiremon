extends AnimatedSprite2D


#Labels
@onready var HpBar = $"../../SelectedPartnerHp"
@onready var Sprite = $"../../.."

func update() -> void:
	sprite_frames = Sprite.selected_partner.get_node("CreatureSprite").sprite_frames
	play("icon")
	var percentage = (float(HpBar.value) / HpBar.max_value) * 100 
	if percentage < 25:
		frame = 3
	elif  percentage < 50:
		frame = 2
	elif  percentage < 75:
		frame = 1
	else:
		frame = 0
