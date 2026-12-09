
extends Control

@onready var player = get_parent().get_parent()

func _ready():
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
