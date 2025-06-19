extends Control


func update(shield) -> void:
	$ShieldIcon/ShieldLabel.text = str(shield)
