extends ProgressBar

@onready var Parent = $"../.."
@onready var ChildLabel = $"HpLabel"
 
func _ready():
	
	#Setting Style
	var stylebox = StyleBoxFlat.new()
	stylebox.bg_color = Color(1,0,0)
	self.add_theme_stylebox_override("fill", stylebox)

func update() -> void:
	max_value = Parent.selected_partner.max_hp
	value = Parent.selected_partner.current_hp
	ChildLabel.text = "%d / %d" % [Parent.selected_partner.current_hp, Parent.selected_partner.max_hp]
