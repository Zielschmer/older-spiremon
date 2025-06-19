extends Node

class_name Action

var action_name: String
var action_user
var action_target
	
func _init(card_name, card_user, card_target):
	self.action_name = card_name
	self.action_user = card_user
	self.action_target = card_target
