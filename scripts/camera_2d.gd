extends Camera2D


func _ready() -> void:
	SignalBus.shake_camera.connect(shake_camera)

func shake_camera():
	var tween = create_tween()
	var original_offset = self.offset
	var shake_strength = 15.0
	var shake_duration = 0.05

	# Generate a random shake offset
	var random_offset = Vector2(
		randf_range(-shake_strength, shake_strength),
		randf_range(-shake_strength, shake_strength)
	)

	# Animate to the random offset
	tween.tween_property(self, "offset", original_offset + random_offset, shake_duration)

	# Animate back to the original offset
	tween.tween_property(self, "offset", original_offset, shake_duration)
