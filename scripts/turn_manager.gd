extends Node


var turn_order = []
var current_turn_index = 0
var turn_counter = 0

var active_partner = []
var current_active_index = 0

var sword_cursor = load("res://sprites/attack_cursor.png")

func _ready():
	SignalBus.join_fight.connect(add_turn)
	SignalBus.left_fight.connect(sub_turn)
	SignalBus.enter_partner.connect(add_partner)
	SignalBus.exit_partner.connect(sub_partner)
	SignalBus.pass_turn.connect(finished_turn)
	SignalBus.initial_partner.connect(change_partner)
	SignalBus.player_turn.connect(player_turn)
	SignalBus.changed_partner_click.connect(change_partner)
 
func next_turn():
	if turn_order.is_empty():
		print("No entities in turn order.")
		return
	print("Index: %d" % current_turn_index)
	var current_entity = turn_order[current_turn_index]
	current_entity.start_turn()
	turn_counter += 1

func player_turn():
	if turn_counter > 1:
		for partner in active_partner:
			partner.sub_shield(partner.shield)
			partner.add_mp(partner.max_mp - partner.current_mp)

func finished_turn():
	current_turn_index += 1
	if current_turn_index > (turn_order.size()-1):
		current_turn_index = 0
	next_turn()

func add_turn(entity: Variant):
	turn_order.push_back(entity)

func sub_turn(entity: Variant):
	for turn in turn_order:
		if turn == entity:
			print("turn erased")
			turn_order.erase(turn)

#partner tab controls can go to the player_control scene
func add_partner(entity):
	active_partner.push_front(entity)
	SignalBus.emit_signal("active_partner")

func sub_partner(entity):
	for partner in active_partner:
		if partner == entity:
			active_partner.erase(partner)
			
		if current_active_index >= active_partner.size():
			current_active_index = 0

	if active_partner.size() > 0:
		change_partner(null)
	else:
		current_active_index = 0  
	

func _input(event):
	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_TAB:
			change_partner(null)

func change_partner(partner):
	if active_partner.is_empty():
		print("No active partners available.")
		return
	
	if active_partner[current_active_index] != partner:
		current_active_index = (current_active_index + 1) % active_partner.size()
		
	SignalBus.emit_signal("changed_partner", active_partner[current_active_index])
