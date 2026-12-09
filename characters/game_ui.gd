
extends Control

@onready var player = get_parent().get_parent()

func _ready():
	
	$InteractButton.pressed.connect(_on_interact_pressed)
	
	$MoveUpButton.button_down.connect(_on_up_down)
	$MoveUpButton.button_up.connect(_on_up_up)

	$MoveDownButton.button_down.connect(_on_down_down)
	$MoveDownButton.button_up.connect(_on_down_up)

	$MoveLeftButton.button_down.connect(_on_left_down)
	$MoveLeftButton.button_up.connect(_on_left_up)

	$MoveRightButton.button_down.connect(_on_right_down)
	$MoveRightButton.button_up.connect(_on_right_up)
	
	process_mode = Node.PROCESS_MODE_ALWAYS

	$PauseButton.pressed.connect(toggle_pause)
	$InventoryButton.pressed.connect(toggle_inventory)
	$PausePanel/ResumeButton.pressed.connect(resume_game)
	$PausePanel/ExitButton.pressed.connect(exit_game)

	$PausePanel.visible = false
	$InventoryPanel.visible = false

	refresh_inventory()

func _process(_delta):
	if Input.is_action_just_pressed("pause"):
		toggle_pause()

	if Input.is_action_just_pressed("inventory"):
		toggle_inventory()

func toggle_pause():
	var paused = not get_tree().paused
	get_tree().paused = paused
	$PausePanel.visible = paused

	if paused:
		$InventoryPanel.visible = false

func resume_game():
	get_tree().paused = false
	$PausePanel.visible = false

func toggle_inventory():
	if get_tree().paused:
		return

	$InventoryPanel.visible = not $InventoryPanel.visible

	refresh_inventory()

func refresh_inventory():
	$InventoryPanel/WoodLabel.text = "Wood: " + str(player.wood_count)
	$InventoryPanel/FoodLabel.text = "Food: " + str(player.food_count)

func exit_game():
	get_tree().paused = false
	get_tree().quit()



func _on_up_down():
	Input.action_press("move_up")

func _on_up_up():
	Input.action_release("move_up")

func _on_down_down():
	Input.action_press("move_down")

func _on_down_up():
	Input.action_release("move_down")

func _on_left_down():
	Input.action_press("move_left")

func _on_left_up():
	Input.action_release("move_left")

func _on_right_down():
	Input.action_press("move_right")

func _on_right_up():
	Input.action_release("move_right")
	
func _on_interact_pressed():
	if not get_tree().paused:
		player.try_interact()
