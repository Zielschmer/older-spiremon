extends Control


#Labels
@onready var Frontline = $Frontline
@onready var Backline = $Backline

var unit = preload("res://scenes/Enemy.tscn")
var front_spots = [Vector2(104, 302), Vector2(104, 94)]
var back_spots = [Vector2(104, 94), Vector2(104, 302)]
var area_counter = 0
var loading_bar = 0

func _ready() -> void:
	SignalBus.spawn_enemies.connect(spawn_units)
	SignalBus.target_enemy_front.connect(target_front)
	SignalBus.target_any_enemy.connect(target_any)
	SignalBus.target_enemy_back.connect(target_back)
	SignalBus.left_fight.connect(left_fight)

func area_ready(area):
	match area_counter:
		0:
			area.spots = front_spots
		1:
			area.spots = back_spots
	area_counter += 1
	return true

func loading():
	loading_bar += 1
	if loading_bar == 2:
		SignalBus.emit_signal("enemy_area_loaded")
	return true

func spawn_units():
	var unit0 = unit.instantiate()
	Frontline.add_member(unit0)
	unit0.load_data(preload("res://creatures/enemy_1.tres"))
	SignalBus.emit_signal("join_fight", unit0)

	var unit1 = unit.instantiate()
	Frontline.add_member(unit1)
	unit1.load_data(preload("res://creatures/enemy_1.tres"))
	SignalBus.emit_signal("join_fight", unit1)

	var unit2 = unit.instantiate()
	Backline.add_member(unit2)
	unit2.load_data(preload("res://creatures/enemy_2.tres"))
	SignalBus.emit_signal("join_fight", unit2)

	SignalBus.emit_signal("enemies_loaded")

func target_front():
	if Frontline.members.size() > 0:
		Frontline.target_members()
	else:
		Backline.target_members()

func target_any():
	Frontline.target_members()
	Backline.target_members()

func target_back():
	if Backline.members.size() > 0:
		Backline.target_members()
	else:
		Frontline.target_members()

func left_fight(creature):
	if !Frontline.sub_member(creature):
		Backline.sub_member(creature)
	if Frontline.members.size() < 1 and Backline.members.size() < 1:
		SignalBus.emit_signal("victory")
