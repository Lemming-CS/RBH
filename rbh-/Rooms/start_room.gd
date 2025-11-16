extends Node2D

@onready var room_area = $RoomArea
@onready var enemies_root = Node2D.new()

var enemies = []

func _ready():
	for marker in $SpawnPoints.get_children():
		marker.spawn_enemy()

	
	# Collect enemies for activation
	for e in get_children():
		if e.is_in_group("enemies"):
			enemies.append(e)
			e.set_active(false) # start inactive
	room_area.connect("body_entered", Callable(self, "_on_room_entered"))
	room_area.connect("body_exited", Callable(self, "_on_room_exited"))

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("player entered")
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		print("player exited")
