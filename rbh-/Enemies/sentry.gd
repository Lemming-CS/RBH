extends CharacterBody2D

@export var projectile_scene_red = preload("res://Enemy bullets/Red_bullet.tscn")
@export var projectile_scene_blue = preload("res://Enemy bullets/Blue_bullet.tscn")
@export var knockback_strength := 200.0
@onready var anim = get_node("AnimatedSprite2D")
var rng = RandomNumberGenerator.new()
var ranint = rng.randi_range(1, 2)
var knockback := Vector2.ZERO
var hp = 100
var shoot = false
func take_damage(amount, direction):
	hp -= amount
	knockback = direction * knockback_strength
	if hp <= 0:
		die()

func _ready():
	if ranint == 1:
			var tween = get_tree().create_tween()
			tween.tween_property(self, "modulate:g", 1, 0.01)
			tween.tween_property(self, "modulate:b", 1, 0.01)
			tween.tween_property(self, "modulate:r", 255, 0.01)
	elif ranint == 2:
			var tween = get_tree().create_tween()
			tween.tween_property(self, "modulate:g", 1, 0.01)
			tween.tween_property(self, "modulate:b", 255, 0.01)
			tween.tween_property(self, "modulate:r", 1, 0.01)
		

func die():
	queue_free()
		

func enemy_shoot_red():
	anim.play("Shoot")
	var player = get_tree().get_first_node_in_group("player")
	var bullet = projectile_scene_red.instantiate()
	var bullets_parent = get_tree().current_scene.get_node_or_null("EnemyBullets")
	if bullets_parent:
		bullets_parent.add_child(bullet)
	else:
		get_tree().current_scene.add_child(bullet)
	bullet.global_position = self.global_position
	var target = player.global_position
	bullet.direction = (target - self.global_position).normalized()

func enemy_shoot_blue():
	anim.play("Shoot")
	var player = get_tree().get_first_node_in_group("player")
	var bullet = projectile_scene_blue.instantiate()
	var bullets_parent = get_tree().current_scene.get_node_or_null("EnemyBullets")
	if bullets_parent:
		bullets_parent.add_child(bullet)
	else:
		get_tree().current_scene.add_child(bullet)
	bullet.global_position = self.global_position
	var target = player.global_position
	bullet.direction = (target - self.global_position).normalized()
func _process(delta: float) -> void:
	if knockback.length() > 1:
		velocity = knockback
		knockback = knockback.move_toward(Vector2.ZERO, 700 * delta)
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func _on_player_detect_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$Timer.start()

func _on_collision_damage_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if not body.invincible:
			body.take_damage(2)


func _on_player_detect_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		$Timer.stop()


func _on_timer_timeout() -> void:
	if ranint == 1:
		enemy_shoot_red()
	elif ranint == 2:
		enemy_shoot_blue()
