extends Area2D


var dragging = false
var selected = false
var old_position = Vector2.ZERO
var user_type

#Labels
@onready var Parent = $".."

func _ready() -> void:
	SignalBus.can_use_type.connect(can_use_type)

func _on_card_mouse_entered():
	self.scale = Vector2(0.65, 0.65)
	selected = true
	self.z_index = 1

func _on_card_mouse_exited():
	self.scale = Vector2(0.6, 0.6)
	selected = false
	self.z_index = 0

func _input(event):
	if event is InputEventMouseButton and selected:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				dragging = true
			else:
				dragging = false
				if position.y < -250:
					print("Card Type: %s" % Parent.type)
					print("User Type: %s" % user_type)
					if Parent.type != CardData.CardType.GRAY and Parent.type != user_type:
						position = Vector2(0,0)
					else:
						visible = false
						var card_cost = int($CostLabel.text)
						SignalBus.card_user.connect(effect)
						SignalBus.emit_signal("mp_check", card_cost)
				else:
					position = Vector2(0,0)
	elif event is InputEventMouseMotion and dragging:
		position += event.relative

func effect(user):
	var card_name = $NameLabel.text
	var target = null
	if user:
		match $"..".target:
			0:
				pass
			1:
				SignalBus.emit_signal("target_ally")
				target = await can_cancel()
				if !target:
					return
			2:
				SignalBus.emit_signal("target_enemy_front")
				target = await can_cancel()
				if !target:
					return
			3:
				SignalBus.emit_signal("target_any_enemy")
				target = await can_cancel()
				if !target:
					return
			4:
				SignalBus.emit_signal("target_enemy_back")
				target = await can_cancel()
				if !target:
					return	
		SignalBus.emit_signal("card_played", card_name, user, target)
		var card_cost = int($CostLabel.text)
		user.sub_mp(card_cost)
		SignalBus.emit_signal("mp_change")
		SignalBus.card_user.disconnect(effect)
		SignalBus.emit_signal("remove_from_hand", card_name, $"..".get_instance_id())
	else:
		visible = true
		position = Vector2(0,0)
		SignalBus.card_user.disconnect(effect)

func can_cancel():
	visible = false
	var target = await SignalBus.card_target
	if !target:
		visible = true
		SignalBus.card_user.disconnect(effect)
		position = Vector2(0,0)
	return target

func can_use_type(card_type):
	user_type = card_type
