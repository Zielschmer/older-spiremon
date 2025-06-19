extends Node


@onready var Parent = $".."

var bubble_projectil = preload("res://scenes/BubbleProjectil.tscn")
var spit_projectil = preload("res://scenes/SpitProjectil.tscn")
var shield_up = preload("res://scenes/ShieldUpAnimation.tscn")

func action_search(action):
	var User = action.action_user
	var Target = action.action_target
	var UserSprite = User.get_node("CreatureSprite")
	match action.action_name:
		"Attack":
			var damage = User.action_value
			UserSprite.play("opening_mouth")
			await UserSprite.animation_finished
			var Projectil = bubble_projectil.instantiate()
			User.add_child(Projectil)
			Projectil.get_node("BubbleSprite").flip_h = true
			Projectil.position = Vector2(-64,0)
			Projectil.set_target(Target)
			await Projectil.hit
			Target.take_damage(damage)
			UserSprite.play("closing_mouth")
			await UserSprite.animation_finished
			UserSprite.play("idle")
		"Spit":
			var damage = User.action_value
			UserSprite.play("opening_mouth")
			await UserSprite.animation_finished
			var Projectil = spit_projectil.instantiate()
			User.add_child(Projectil)
			Projectil.get_node("SpitSprite").flip_h = true
			Projectil.position = Vector2(-64,0)
			Projectil.set_target(Target)
			await Projectil.hit
			Target.take_damage(damage)
			UserSprite.play("closing_mouth")
			await UserSprite.animation_finished
			UserSprite.play("idle")
		"Shield":
			var ShieldUp = shield_up.instantiate()
			User.add_child(ShieldUp)
			ShieldUp.shield()
			await ShieldUp.get_node("ShieldUpSprite").animation_finished
			var shield = User.action_value
			action.action_user.add_shield(shield)
		_:
			print("Alguma coisa deu errado, meu patrão.")
	
	SignalBus.emit_signal("enemy_finished_action")
