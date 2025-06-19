extends ProgressBar


@onready var Parent = $".."
@onready var ChildLabel = $"MpLabel"
 
func _ready():
	
	#Setting Style
	var stylebox = StyleBoxFlat.new()
	stylebox.bg_color = Color(0,0,1)
	self.add_theme_stylebox_override("fill", stylebox)
	
func update():
	max_value = Parent.max_mp
	value = Parent.current_mp
	ChildLabel.text = "%d / %d" % [Parent.current_mp, Parent.max_mp]
