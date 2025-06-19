extends Area2D

signal hit

var target = null
var speed = 600

func set_target(t):
	target = t

func _process(delta):
	if target:
		var direction = (target.global_position - global_position).normalized()
		position += direction * speed * delta
		if global_position.distance_to(target.global_position) < 128:
			emit_signal("hit")
			speed = 0
			$TackleCloneSprite.play("opening_mouth")
			await $TackleCloneSprite.animation_finished
			queue_free()
