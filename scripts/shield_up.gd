extends Control


var Parent

func _ready() -> void:
	Parent = $".."

func shield():
	$ShieldUpSprite.play("default")
	await $ShieldUpSprite.animation_finished
	self.queue_free()

func bash():
	$ShieldUpSprite.play("bash")
