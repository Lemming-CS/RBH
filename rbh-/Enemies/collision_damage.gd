extends Area2D

func _process(delta):
	for body in get_overlapping_bodies():
		if body.name == "Player":  # or check by name
			if not body.invincible:
				body.take_damage(2)
