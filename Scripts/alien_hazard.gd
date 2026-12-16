extends Area2D

@export var patrol_wait_time = 0.7
var is_waiting = false

@export var speed = 70.0
@export var point_a: Marker2D
@export var point_b: Marker2D

var damage_amount = 20
var target_index = 1
var patrol_points: Array[Vector2] = []
var can_patrol = false

@onready var animation = $AnimatedSprite2D

func _ready():
	if point_a == null or point_b == null:
		push_warning("Alien patrol points are not assigned!")
		return


	patrol_points = [
		point_a.global_position,
		point_b.global_position
	]

	target_index = 1
	can_patrol = true

func _physics_process(delta):
	if not can_patrol or is_waiting:
		return

	var target = patrol_points[target_index]
	var direction = global_position.direction_to(target)

	global_position = global_position.move_toward(target, speed * delta)

	if global_position.distance_to(target) < 1.0:
		target_index = 1 - target_index
		is_waiting = true
		await get_tree().create_timer(patrol_wait_time).timeout
		is_waiting = false

	update_animation(direction)

func update_animation(direction):
	var new_animation = ""

	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			new_animation = "Alien Right"
		else:
			new_animation = "Alien Left"
	else:
		if direction.y > 0:
			new_animation = "Alien Down"
		else:
			new_animation = "Alien Up"

	if animation.animation != new_animation:
		animation.play(new_animation)
func _on_body_entered(body):
	if body.has_method("take_damage"):
		body.take_damage(damage_amount)
		print("Player touched an alien hazard!")
