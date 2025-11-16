extends Marker2D

@export var easy_enemy_pool = [
	preload("res://Enemies/sentry.tscn"),
	preload("res://Enemies/goblin.tscn")
]

func spawn_enemy():
	# pick a random enemy scene
	var enemy_scene = easy_enemy_pool.pick_random()
	var new_enemy = enemy_scene.instantiate()
	
	# add to the room, not to the marker itself
	var room = get_parent() # parent node (your room)
	if room.has_node("Enemies"):
		room.get_node("Enemies").add_child(new_enemy)
	else:
		room.add_child(new_enemy)

	# place enemy at this marker's position
	new_enemy.global_position = global_position
