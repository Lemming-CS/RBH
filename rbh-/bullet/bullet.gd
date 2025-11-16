extends Area2D

@export var speed := 1200
var direction := Vector2.ZERO
var hit_enemy = false
@onready var anim = get_node("AnimatedSprite2D")
func _ready():
	$particles.emitting = false

func _process(delta):
	if not hit_enemy:
		position += direction * speed * delta
		anim.play("Fly")
	else:
		pass

func _on_area_entered(area: Area2D) -> void:
	if hit_enemy:
		return  # already hit something, ignore future collisions

	if area.get_parent().is_in_group("enemies") and area.name == "hitbox":
		hit_enemy = true  # immediately mark as hit
		area.get_parent().take_damage(10, direction)
		anim.play("Hit")
		$particles.emitting = true
		speed = 0  # stop moving
		set_deferred("monitoring", false)  # disable further collisions
		await get_tree().create_timer(0.2).timeout
		queue_free()  # destroy bullet after short delay
