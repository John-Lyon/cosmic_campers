

extends Control

func _ready():
	get_tree().paused = false

	var restart_button = $CenterContainer/VBoxContainer/RestartButton
	var quit_button = $CenterContainer/VBoxContainer/QuitButton

	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	print("Game Over buttons connected!")


func _on_restart_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/cosmic_campers.tscn")


func _on_quit_pressed():
	get_tree().quit()
