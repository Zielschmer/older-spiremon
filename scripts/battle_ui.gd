extends Control

#Labels
@onready var Icon = $TopUi/SelectedPartnerIcon/SelectedParnerSprite
@onready var HpBar = $TopUi/SelectedPartnerHp
@onready var MpBar = $TopUi/SelectedPartnerMp
@onready var Shield = $TopUi/SelectedPartnerShield
var selected_partner

func _ready():
	SignalBus.changed_partner.connect(change_selected)
	SignalBus.mp_change.connect(mp_change)
	SignalBus.hp_change.connect(hp_change)
	SignalBus.shield_change.connect(shield_change)
	SignalBus.full_update.connect(full_update)
	SignalBus.enemy_finished_action.connect(full_update)

func change_selected(partner):
	selected_partner = partner
	full_update()

func mp_change():
	MpBar.update()

func hp_change():
	Icon.update()
	HpBar.update()

func shield_change():
	Shield.update()

func full_update():
	Icon.update()
	HpBar.update()
	MpBar.update()
	Shield.update()
	SignalBus.emit_signal("can_use_type", selected_partner.type)
