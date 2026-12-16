
extends Area2D

var nearby_player = null

func _on_body_entered(body):
	if body is CharacterBody2D:
		nearby_player = body
		print("Escape route found! interact to escape.")

func _on_body_exited(body):
	if body == nearby_player:
		nearby_player = null


func interact():
	if nearby_player == null:
		print("You are too far away!")
		return

	var generator = get_tree().get_first_node_in_group("generator")

	if generator == null or not generator.generator_activated:
		print("The generator must be restored first!")
		return

	print("You escaped the spaceship!")

	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/victory_screen.tscn")
