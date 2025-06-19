extends ProgressBar

@onready var Parent = $"../.."
@onready var ChildLabel = $"MpLabel"
 
func _ready():
	
	#Setting Style
	var stylebox = StyleBoxFlat.new()
	stylebox.bg_color = Color(0,0,1)
	self.add_theme_stylebox_override("fill", stylebox)
	
	#Signals
	SignalBus.mp_check.connect(mp_check)

func update() -> void:
	max_value = Parent.selected_partner.max_mp
	value = Parent.selected_partner.current_mp
	ChildLabel.text = "%d / %d" % [Parent.selected_partner.current_mp, Parent.selected_partner.max_mp]

func mp_check(cost):
	if cost <= value:
		SignalBus.emit_signal("card_user", Parent.selected_partner)
		return
	SignalBus.emit_signal("card_user", false)
