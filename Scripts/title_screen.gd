
extends Control

func _ready():
	$CenterContainer/VBoxContainer/StartButton.pressed.connect(_on_play_pressed)
	$CenterContainer/VBoxContainer/QuitButton.pressed.connect(_on_quit_pressed)


func _on_play_pressed():
	print("Starting Cosmic Campers!")
	GameData.saved_food = 0
	GameData.saved_wood = 0
	get_tree().change_scene_to_file("res://Scenes/cosmic_campers.tscn")


func _on_quit_pressed():
	print("Quitting Cosmic Campers!")
	get_tree().quit()
