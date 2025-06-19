extends Control


@onready var Parent = $".."

var spots: Array

var members: Array
var members_index: int = 0

func _ready():
	call_deferred("starting")
	
func starting():
	await Parent.area_ready(self)
	await Parent.loading()

func add_member(creature):
	if members_index > (spots.size() - 1):
		members_index = 0
	members.push_back(creature)
	add_child(creature)
	creature.position = spots[members_index]
	members_index += 1
	return true

func sub_member(creature):
	members_index -= 1
	if members_index < 0:
		members_index = 0
	for member in members:
		if member == creature:
			members.erase(member)
			return true
	return false

func get_member():
	return get_children()

func target_members():
	for member in members:
		member.targetable_on()
