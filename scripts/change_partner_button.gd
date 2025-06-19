extends Button


func _on_pressed() -> void:
	SignalBus.emit_signal("changed_partner_click", null)
