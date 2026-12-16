
extends Control

func _ready():
	get_tree().paused = false

	var restart_button = $CenterContainer/VBoxContainer/RestartButton
	var quit_button = $CenterContainer/VBoxContainer/QuitButton

	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	print("Victory Screen buttons connected!")


func _on_restart_pressed():
	print("Restarting game from campsite!")

	get_tree().paused = false

	GameData.saved_food = 0
	GameData.saved_wood = 0

	get_tree().change_scene_to_file("res://Scenes/cosmic_campers.tscn")

func _on_quit_pressed():
	print("Quit clicked!")
	get_tree().quit()
