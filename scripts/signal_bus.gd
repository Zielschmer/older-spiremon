extends Node


#Game Start Signals
@warning_ignore("unused_signal")
signal enemy_area_loaded
@warning_ignore("unused_signal")
signal spawn_enemies
@warning_ignore("unused_signal")
signal enemies_loaded
@warning_ignore("unused_signal")
signal player_area_loaded
@warning_ignore("unused_signal")
signal active_partner
@warning_ignore("unused_signal")
signal partners_loaded
@warning_ignore("unused_signal")
signal initial_partner

@warning_ignore("unused_signal")
signal join_fight(entity)
@warning_ignore("unused_signal")
signal left_fight(entity)
@warning_ignore("unused_signal")
signal enter_partner(entity)
@warning_ignore("unused_signal")
signal exit_partner(entity)
@warning_ignore("unused_signal")
signal pass_turn

@warning_ignore("unused_signal")
signal mp_check(cost: int)
@warning_ignore("unused_signal")
signal can_use_type(card_type: CardData.CardType)
@warning_ignore("unused_signal")
signal card_user(user)
@warning_ignore("unused_signal")
signal card_target()
@warning_ignore("unused_signal")
signal target_ally(target)
@warning_ignore("unused_signal")
signal target_enemy_front(target)
@warning_ignore("unused_signal")
signal target_any_enemy(target)
@warning_ignore("unused_signal")
signal target_enemy_back(target)
@warning_ignore("unused_signal")
signal card_played(name, user, target)
@warning_ignore("unused_signal")
signal remove_from_hand(name, id)
@warning_ignore("unused_signal")
signal invert_lines()

@warning_ignore("unused_signal")
signal hp_change()
@warning_ignore("unused_signal")
signal mp_change()
@warning_ignore("unused_signal")
signal shield_change()
@warning_ignore("unused_signal")
signal full_update()

@warning_ignore("unused_signal")
signal projectile_hit(target)

@warning_ignore("unused_signal")
signal action_queue_free()
@warning_ignore("unused_signal")
signal action_queue_full()

@warning_ignore("unused_signal")
signal changed_partner_click(partner)
@warning_ignore("unused_signal")
signal changed_partner(partner)
@warning_ignore("unused_signal")
signal player_turn

@warning_ignore("unused_signal")
signal enemy_action(action)
@warning_ignore("unused_signal")
signal random_partner_front()
@warning_ignore("unused_signal")
signal random_partner_any()
@warning_ignore("unused_signal")
signal random_partner_back()
@warning_ignore("unused_signal")
signal target_partner(target)
@warning_ignore("unused_signal")
signal enemy_finished_action

@warning_ignore("unused_signal")
signal draw_card(amount)

@warning_ignore("unused_signal")
signal shake_camera(amount)

@warning_ignore("unused_signal")
signal victory()
@warning_ignore("unused_signal")
signal defeat()
