extends CharacterBody2D

const SPEED = 400.0
@onready var anim = $AnimatedSprite2D
@export var projectile_scene = preload("res://bullet/bullet.tscn")

var invincible = false
var player_red = true
var player_blue = false
var last_dir = "down" # default facing
var move_vec := Vector2.ZERO

func _ready():
	add_to_group("player")
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func take_damage(amount):
	Game.PlayerHP -= amount
	invincible = true
	await get_tree().create_timer(0.5).timeout
	invincible = false

func shoot():
	var bullet = projectile_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	var target = get_global_mouse_position()
	bullet.direction = (target - global_position).normalized()

var friction := 1800.0
var accel := 3000.0
func _physics_process(delta):
	if Game.PlayerHP <= 0:
		get_tree().change_scene_to_file("res://Main.tscn")
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		Utils.load_game()
		return

	var input_dir = Vector2.ZERO
	input_dir.x = Input.get_axis("ui_left", "ui_right")
	input_dir.y = Input.get_axis("ui_up", "ui_down")
	input_dir = input_dir.normalized()

	# --- Direction priority (horizontal > vertical) ---
	if Input.is_action_pressed("ui_left"):
		last_dir = "left"
	elif Input.is_action_pressed("ui_right"):
		last_dir = "right"
	elif Input.is_action_pressed("ui_up"):
		last_dir = "up"
	elif Input.is_action_pressed("ui_down"):
		last_dir = "down"

	# --- Acceleration and friction (sliding) ---
	if input_dir != Vector2.ZERO:
		velocity = velocity.move_toward(input_dir * SPEED, accel * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	move_and_slide()

	# --- Animation ---
	if input_dir != Vector2.ZERO or velocity.length() > 10:
		play_run_anim()
	else:
		play_idle_anim()

	# --- Color switch ---
	if Input.is_action_just_pressed("change_color"):
		player_red = not player_red
		player_blue = not player_blue

	# --- Shooting ---
	if Input.is_action_just_pressed("shoot"):
		shoot()

	# --- Move cursor sprite ---
	$cursor.global_position = get_global_mouse_position()



func update_last_dir(vec: Vector2) -> void:
	if Input.is_action_pressed("ui_right"):
		last_dir = "right"
	elif Input.is_action_pressed("ui_left"):
		last_dir = "left"
	elif Input.is_action_pressed("ui_down"):
		last_dir = "down"
	elif Input.is_action_pressed("ui_up"):
		last_dir = "up"
	else:
		# fallback if moving diagonally
		if abs(vec.x) > abs(vec.y):
			last_dir = "right" if vec.x > 0 else "left"
		else:
			last_dir = "down" if vec.y > 0 else "up"


func play_run_anim():
	var color = "red" if player_red else "blue"
	match last_dir:
		"up":
			anim.play("Run_up_%s" % color)
		"down":
			anim.play("Run_down_%s" % color)
		"left":
			anim.flip_h = true
			anim.play("Run_right_%s" % color)
		"right":
			anim.flip_h = false
			anim.play("Run_right_%s" % color)

func play_idle_anim():
	var color = "red" if player_red else "blue"
	match last_dir:
		"up":
			anim.play("Idle_up_%s" % color)
		"down":
			anim.play("Idle_down_%s" % color)
		"left":
			anim.flip_h = true
			anim.play("Idle_right_%s" % color)
		"right":
			anim.flip_h = false
			anim.play("Idle_right_%s" % color)
