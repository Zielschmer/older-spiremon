extends Control


#Labels
@onready var Frontline = $Frontline
@onready var Backline = $Backline

var unit = preload("res://scenes/Partner.tscn")
var front_spots = [Vector2(104, 104), Vector2(104, 272)]
var back_spots = [Vector2(104, 272), Vector2(104, 104)]
var area_counter = 0
var loading_bar = 0

func _ready() -> void:
	SignalBus.random_partner_front.connect(random_partner_front)
	SignalBus.random_partner_any.connect(random_partner_any)
	SignalBus.random_partner_back.connect(random_partner_back)
	SignalBus.exit_partner.connect(exit_partner)
	SignalBus.invert_lines.connect(invert)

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
		SignalBus.emit_signal("player_area_loaded")
	return true

func spawn_units():
	var unit0 = unit.instantiate()
	Frontline.add_member(unit0)
	unit0.load_data(preload("res://creatures/cool.tres"))
	SignalBus.emit_signal("enter_partner", unit0)

	var unit1 = unit.instantiate()
	Backline.add_member(unit1)
	unit1.load_data(preload("res://creatures/cute.tres"))
	SignalBus.emit_signal("enter_partner", unit1)
	
	SignalBus.emit_signal("partners_loaded")

func random_partner_front():
	var target
	if Frontline.members.size() > 0:
		target = Frontline.members[randi() % Frontline.members.size()]
	else:
		target = Backline.members[randi() % Backline.members.size()]
	SignalBus.emit_signal("target_partner", target)
	
func random_partner_any():
	var any_line = Frontline.members + Backline.members
	var target = any_line[randi() % any_line.size()]
	SignalBus.emit_signal("target_partner", target)
	
func random_partner_back():
	var target
	if Backline.members.size() > 0:
		target = Backline.members[randi() % Backline.members.size()]
	else:
		target = Frontline.members[randi() % Frontline.members.size()]
	SignalBus.emit_signal("target_partner", target)

func exit_partner(creature):
	if !Frontline.sub_member(creature):
		Backline.sub_member(creature)
	if Frontline.members.size() < 1 and Backline.members.size() < 1:
		SignalBus.emit_signal("victory")

func invert():
	var Front = Frontline.get_member()[0]
	var Back = Backline.get_member()[0]
	var FrontSprite = Front.get_node("CreatureSprite")
	var BackSprite = Back.get_node("CreatureSprite")
	FrontSprite.play("turn_light")
	BackSprite.play("turn_light")
	await FrontSprite.animation_finished
	await BackSprite.animation_finished
	await Frontline.sub_member(Front)
	await Backline.sub_member(Back)
	Frontline.remove_child(Front)
	Backline.remove_child(Back)
	Frontline.add_member(Back)
	Backline.add_member(Front)
	FrontSprite.play("light_back")
	BackSprite.play("light_back")
	await BackSprite.animation_finished
	await FrontSprite.animation_finished
	FrontSprite.play("idle")
	BackSprite.play("idle")
