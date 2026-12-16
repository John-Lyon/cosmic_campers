

extends CharacterBody2D

const SPEED = 110.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var wood_count = 0
var food_count = 0
var energy_count = 0

var max_health = 100
var health = 100

var damage_cooldown = 1.5
var can_take_damage = true


func _ready():
	food_count = GameData.saved_food
	print("Food carried onto spaceship: ", food_count)


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	velocity = direction * SPEED
	move_and_slide()

	update_animation(direction)


func update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		animated_sprite.stop()
		return

	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			animated_sprite.play("walk_right")
		else:
			animated_sprite.play("walk_left")
	else:
		if direction.y > 0:
			animated_sprite.play("walk_down")
		else:
			animated_sprite.play("walk_up")


func collect_wood():
	wood_count += 1
	$HUD/GameUI.refresh_inventory()

	var message = $PickupMessage
	message.text = "+1 Wood Collected! Total: " + str(wood_count)
	message.visible = true

	print("Wood collected: ", wood_count)
	update_campsite_hud()

	await get_tree().create_timer(1.5).timeout
	message.visible = false


func collect_food():
	food_count += 1
	GameData.saved_food = food_count
	$HUD/GameUI.refresh_inventory()

	var message = $PickupMessage
	message.text = "+1 FOOD COLLECTED! Total: " + str(food_count)
	message.visible = true

	print("Food collected: ", food_count)
	update_campsite_hud()

	await get_tree().create_timer(1.5).timeout
	message.visible = false


func use_food():
	if food_count <= 0:
		print("You have no food!")
		return

	if health >= max_health:
		print("Your health is already full!")
		return

	food_count -= 1
	GameData.saved_food = food_count
	health = min(health + 20, max_health)

	print("You ate food! Health: ", health)
	print("Food remaining: ", food_count)

	var health_label = get_tree().get_first_node_in_group("health_label")

	if health_label:
		health_label.text = "Health: " + str(health) + "/" + str(max_health)

		if health <= 30:
			health_label.add_theme_color_override("font_color", Color.RED)
		elif health <= 60:
			health_label.add_theme_color_override("font_color", Color.YELLOW)
		else:
			health_label.add_theme_color_override("font_color", Color.WHITE)

	var game_ui = get_node_or_null("HUD/GameUI")
	if game_ui:
		game_ui.refresh_inventory()


func collect_energy():
	energy_count += 1
	print("Energy cells collected: ", energy_count)

	var objective_label = get_tree().get_first_node_in_group("objective_label")

	if objective_label:
		objective_label.text = "SHIP OBJECTIVES\n\nFind Energy Cells: " + str(energy_count) + "/3\nRestore Generator: Locked\nFind Escape Route: Locked"


func try_interact():
	var escape_exit = get_tree().get_first_node_in_group("escape_exit")

	if escape_exit and escape_exit.nearby_player != null:
		escape_exit.interact()
		return

	var generator = get_tree().get_first_node_in_group("generator")

	if generator and generator.nearby_player != null:
		generator.interact()
		return

	var campfire = get_tree().get_first_node_in_group("campfire")

	if campfire:
		campfire.interact()


func _unhandled_input(event):
	if event.is_action_pressed("interact") and not event.is_echo():
		try_interact()


func take_damage(amount):
	if not can_take_damage:
		return

	can_take_damage = false

	var actual_damage = max(amount, 25)

	health -= actual_damage
	health = max(health, 0)

	print("Player health: ", health)

	var health_label = get_tree().get_first_node_in_group("health_label")

	if health_label:
		health_label.text = "Health: " + str(health) + "/" + str(max_health)

		if health <= 30:
			health_label.add_theme_color_override("font_color", Color.RED)
		elif health <= 60:
			health_label.add_theme_color_override("font_color", Color.YELLOW)
		else:
			health_label.add_theme_color_override("font_color", Color.WHITE)

	if health <= 0:
		get_tree().paused = false
		get_tree().call_deferred("change_scene_to_file", "res://Scenes/GameOver_screen.tscn")
		return

	await get_tree().create_timer(damage_cooldown).timeout
	can_take_damage = true


func update_campsite_hud():
	var wood_label = get_tree().get_first_node_in_group("wood_label")
	var food_label = get_tree().get_first_node_in_group("food_label")
	var objective_label = get_tree().get_first_node_in_group("objective_label")

	if wood_label:
		wood_label.text = "Wood: " + str(wood_count) + " / 5"

	if food_label:
		food_label.text = "Food: " + str(food_count) + " / 5"

	if objective_label:
		if wood_count >= 5 and food_count >= 5:
			objective_label.text = "Supplies collected! Light the campfire!"
		elif wood_count >= 5:
			objective_label.text = "Wood collected! Find 5 food."
		elif food_count >= 5:
			objective_label.text = "Food collected! Find 5 wood."
		else:
			objective_label.text = "Gather 5 wood and 5 food!"


func _on_eat_food_button_pressed():
	use_food()
