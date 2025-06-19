extends AnimatedSprite2D


func hurt():
	play("hurt")
	await animation_finished
	play("idle")
