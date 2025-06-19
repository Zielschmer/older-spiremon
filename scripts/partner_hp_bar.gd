extends ProgressBar


@onready var Parent = $".."
@onready var ChildLabel = $"HpLabel"
 
func _ready():
	
	#Setting Style
	var stylebox = StyleBoxFlat.new()
	stylebox.bg_color = Color(1,0,0)
	self.add_theme_stylebox_override("fill", stylebox)
	
func update():
	max_value = Parent.max_hp
	value = Parent.current_hp
	ChildLabel.text = "%d / %d" % [Parent.current_hp, Parent.max_hp]
