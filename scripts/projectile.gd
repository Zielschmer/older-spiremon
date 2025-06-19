extends Area2D


var target = null
var speed = 400

func set_target(t):
	target = t

func _process(delta):
	if target:
		var direction = (target.global_position - global_position).normalized()
		position += direction * speed * delta
		if global_position.distance_to(target.global_position) < 64:
			$AnimatedSprite2D.play("hit")
			await $AnimatedSprite2D.animation_finished
			SignalBus.emit_signal("projectile_hit", target)
			queue_free()
