
extends Node

var abduction_started = false

func start_abduction_timer():
	if abduction_started:
		return

	abduction_started = true

	var random_delay = randf_range(1.0, 4.0)

	print("Something is watching from the forest...")

	await get_tree().create_timer(random_delay).timeout

	print("The aliens are coming!")

	await get_tree().create_timer(2.0).timeout

	get_tree().change_scene_to_file("res://Scenes/Spaceship.tscn")
