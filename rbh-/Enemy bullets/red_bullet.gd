extends Area2D

@export var speed := 600
var direction := Vector2.ZERO

func _process(delta):
	position += direction * speed * delta
	var timer = get_tree().create_timer(2)
	await timer.timeout
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.name == "Player":
		if area.get_parent().player_blue:
			if not area.get_parent().invincible:
				area.get_parent().take_damage(2)
				queue_free()
