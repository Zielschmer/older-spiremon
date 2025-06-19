extends "res://scripts/creature.gd"


#AI
var actions = []
var next_action = ""
var action_value = 0
var action_targets

func _ready() -> void:
	SignalBus.card_target.connect(targetable_off)

func plan_next_action():
	next_action = actions[randi() % actions.size()]
	match next_action:
		"Attack":
			action_value = randi_range(5, 10)
			action_targets = 2
		"Shield":
			action_value = randi_range(3, 10)
			action_targets = 0
		"Spit":
			action_value = randi_range(7, 12)
			action_targets = 4
		_: action_value = 0
	await display_intent()

func display_intent():
	var intent_scene = preload("res://scenes/IntentIcon.tscn")
	var IntentIcon = intent_scene.instantiate()
	add_child(IntentIcon)

func start_turn():
	sub_shield(shield)
	get_node("IntentIcon").free()
	SignalBus.target_partner.connect(send_action)
	match action_targets:
		0: send_action(false)
		1: pass
		2: SignalBus.emit_signal("random_partner_front")
		3: SignalBus.emit_signal("random_partner_any")
		4: SignalBus.emit_signal("random_partner_back")
	

func send_action(target):
	var action = Action.new(next_action, self, target)
	SignalBus.emit_signal("enemy_action", action)
	await SignalBus.enemy_finished_action
	plan_next_action()
	SignalBus.target_partner.disconnect(send_action)
	SignalBus.emit_signal("pass_turn")

func add_shield(amount):
	shield += amount
	if ShieldCounter == null:
		ShieldCounter = shield_counter_scene.instantiate()
		add_child(ShieldCounter)
		ShieldCounter.position = Vector2((HpBar.position.x - 16), (HpBar.position.y - 10))
	ShieldCounter.update(shield)
	SignalBus.emit_signal("shield_change")

func die():
	await super()
	get_node("IntentIcon").free()
	SignalBus.emit_signal("left_fight", self)

func load_data(enemy_data: EnemyData):
	max_hp = enemy_data.hp
	current_hp = enemy_data.hp
	actions = enemy_data.actions
	Sprite.sprite_frames = enemy_data.image
	Sprite.play("idle")
	HpBar.update()
	await plan_next_action()
