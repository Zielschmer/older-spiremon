extends Node


@onready var Parent = $".."

var bubble_projectil = preload("res://scenes/BubbleProjectil.tscn")
var heart_projectil = preload("res://scenes/HeartProjectil.tscn")
var shield_up = preload("res://scenes/ShieldUpAnimation.tscn")
var tackle_clone = preload("res://scenes/TackleClone.tscn")

# action_search Explenation:
# Does an action based on the parameter, requested by card of either enemy or partner.
# action_search get's called by action_queue, func _process 

func action_search(action):
	var User = action.action_user
	var Target = action.action_target
	var UserSprite = User.get_node("CreatureSprite")
	Parent.processing = true
	match action.action_name:
		"Attack": attack(User, Target, UserSprite)
		"Shield": shield(User, Target, action)
		"Inversion": inversion()
		"Draw Three": draw_three()
		"Shield Bash": shield_bash(User, Target, UserSprite)
		"Wink": wink(User, Target, UserSprite)
		_:
			print("Alguma coisa deu errado, meu patrão.")
			
	SignalBus.emit_signal("full_update")
	Parent.processing = false

func attack(User, Target, UserSprite):
	var damage = User.attack * 1
	UserSprite.play("opening_mouth")
	await UserSprite.animation_finished
	var Projectil = bubble_projectil.instantiate()
	User.add_child(Projectil)
	Projectil.position = Vector2(32,32)
	Projectil.set_target(Target)
	await Projectil.hit
	Target.take_damage(damage)
	UserSprite.play("closing_mouth")
	await UserSprite.animation_finished
	UserSprite.play("idle")
	
func shield(User, Target, action):
	var ShieldUp = shield_up.instantiate()
	User.add_child(ShieldUp)
	ShieldUp.shield()
	await ShieldUp.get_node("ShieldUpSprite").animation_finished
	var shield = action.action_user.defense * 1
	action.action_user.add_shield(shield)	
	
func inversion():
	SignalBus.emit_signal("invert_lines")
	
func shield_bash(User, Target, UserSprite):
	var damage = User.shield * 1
	var ShieldUp = shield_up.instantiate()
	UserSprite.visible = false
	User.get_node("CreatureShadow").visible = false
	var Clone = tackle_clone.instantiate()
	var CloneSprite = Clone.get_node("TackleCloneSprite")
	CloneSprite.sprite_frames = UserSprite.sprite_frames
	User.add_child(Clone)
	Clone.position = Vector2(32,0)
	Clone.add_child(ShieldUp)
	ShieldUp.bash()
	Clone.set_target(Target)
	CloneSprite.play("jump")
	await Clone.hit
	ShieldUp.free()
	Target.take_damage(damage)
	await CloneSprite.animation_finished
	UserSprite.visible = true
	User.get_node("CreatureShadow").visible = true

func draw_three():
	SignalBus.emit_signal("draw_card", 3)

func wink(User, Target, UserSprite):
	var damage = User.magic * 1.5
	UserSprite.play("wink")
	await UserSprite.animation_finished
	var Projectil = heart_projectil.instantiate()
	User.add_child(Projectil)
	Projectil.position = Vector2(32,-32)
	Projectil.set_target(Target)
	await Projectil.hit
	Target.take_damage(damage)
	UserSprite.play("idle")
