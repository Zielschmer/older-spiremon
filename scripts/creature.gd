class_name Creature
extends CharacterBody2D

#Status
var max_hp = 0
var current_hp = 0
var shield = 0

#Labels
@onready var Sprite = $CreatureSprite
@onready var HpBar = $HpBar
var shield_counter_scene = preload("res://scenes/ShieldCounter.tscn")
var ShieldCounter = null

#Flags
var targetable = false
var selected = false

func add_hp(amount):
	current_hp += amount
	HpBar.update()

func sub_hp(amount):
	current_hp -= amount
	$HpBar.update()
	if current_hp <= 0:
		current_hp = 0
		await die()

func sub_shield(amount):
	shield -= amount
	if shield <= 0:
		shield = 0
		if ShieldCounter != null:
			ShieldCounter.free()
			ShieldCounter = null
	else:
		ShieldCounter.update(shield)
	SignalBus.emit_signal("shield_change")

func take_damage(amount):
	if shield > 0:
		var lost_shield = amount
		amount -= shield
		sub_shield(lost_shield)
	if amount > 0:
		sub_hp(amount)
		if current_hp > 0:
			Sprite.hurt()

func die():
	Sprite.play("die")
	await Sprite.animation_finished
	targetable_off()
	get_node("HpBar").free()

func targetable_on(_irrelevant = null):
	if targetable == false:
		targetable = true
	
func targetable_off(_irrelevant = null):
	if targetable == true:
		targetable = false
		selected = false
		self.scale = Vector2(1, 1)

func _on_control_mouse_entered() -> void:
	if targetable:
		self.scale = Vector2(1.2, 1.2)
		selected = true

func _on_control_mouse_exited() -> void:
	if targetable:
		self.scale = Vector2(1, 1)
		selected = false

func _input(event: InputEvent):
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT and selected:
		SignalBus.emit_signal("card_target", self)
