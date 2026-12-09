extends CharacterBody2D


const SPEED = 150.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(_delta: float) -> void:

	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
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


var wood_count = 0

func collect_wood():
	wood_count += 1
	$HUD/GameUI.refresh_inventory()
	
	var message = $PickupMessage
	message.text = "+1 Wood Collected! Total: " + str(wood_count)
	message.visible = true

	print("Wood collected: ", wood_count)

	await get_tree().create_timer(1.5).timeout
	message.visible = false

var food_count = 0

func collect_food():
	food_count += 1
	$HUD/GameUI.refresh_inventory()

	var message = $PickupMessage
	message.text = "+1 FOOD COLLECTED! Total: " + str(food_count)
	message.visible = true

	print("Food collected: ", food_count)

	await get_tree().create_timer(1.5).timeout
	message.visible = false

func try_interact():
	var campfire = get_tree().get_first_node_in_group("campfire")
	if campfire:
		print("Found the campfire!")
		campfire.interact()
	else:
		print("Could not find the campfire!")


func _unhandled_input(event):
	if event.is_action_pressed("interact") and not event.is_echo():
		try_interact()
