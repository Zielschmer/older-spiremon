extends "res://scripts/creature.gd"

#Status
var max_mp = 0
var current_mp = 0
var partner_type : PartnerData.PartnerType

var attack = 0
var defense = 0
var magic = 0

var type: CardData.CardType

var change = false

#Labels
@onready var MpBar = $MpBar

func _ready() -> void:
	SignalBus.target_ally.connect(targetable_on)
	SignalBus.card_target.connect(targetable_off)

func add_mp(amount):
	current_mp += amount
	MpBar.update()

func sub_mp(amount):
	current_mp -= amount
	MpBar.update()

func add_shield(amount):
	shield += amount
	if ShieldCounter == null:
		ShieldCounter = shield_counter_scene.instantiate()
		add_child(ShieldCounter)
		ShieldCounter.position = Vector2((HpBar.position.x + 109), (HpBar.position.y - 10))
	ShieldCounter.update(shield)
	SignalBus.emit_signal("shield_change")

func die():
	await super()
	SignalBus.emit_signal("exit_partner", self)
	get_node("MpBar").free()

func _on_control_mouse_entered() -> void:
	super()
	if !targetable:
		self.scale = Vector2(1.2, 1.2)
		change = true

func _on_control_mouse_exited() -> void:
	super()
	if !targetable:
		self.scale = Vector2(1, 1)
		change = false

func _input(event: InputEvent):
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT and change:
		SignalBus.emit_signal("changed_partner_click", self)

func load_data(partner_data: PartnerData):
	max_hp = partner_data.hp
	current_hp = partner_data.hp
	max_mp = partner_data.mp
	current_mp = partner_data.mp
	attack = partner_data.attack
	defense = partner_data.defense
	magic = partner_data.magic
	type = partner_data.type
	partner_type = partner_data.partner_type
	Sprite.sprite_frames = partner_data.image
	Sprite.play("idle")
	HpBar.update()
	MpBar.update()
