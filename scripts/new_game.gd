extends Node2D


func _ready() -> void:
	await SignalBus.player_area_loaded
	call_deferred("step_1")

func step_1():
	await $Battleground/PlayerArea.spawn_units()
	call_deferred("step_2")

func step_2():
	await $Battleground/EnemyArea.spawn_units()
	call_deferred("step_3")

func step_3():
	await $TurnManager.change_partner(null)
	call_deferred("step_4")
	
func step_4():
	await $TurnManager.next_turn()
	SignalBus.victory.connect(on_game_over)
	SignalBus.defeat.connect(on_game_win)



func on_game_over():
	$HUD/MessageLabel.text = "Game Over"
	$HUD.visible = true
	$BattleUi.visible = false
	$PlayerControl.visible = false
	get_tree().paused = true

func on_game_win():
	$HUD/MessageLabel.text = "You Win!"
	$HUD.visible = true
	$BattleUi.visible = false
	$PlayerControl.visible = false
	get_tree().paused = true
