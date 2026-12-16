

extends Area2D

var nearby_player = null
var generator_activated = false

func _on_body_entered(body):
	if body is CharacterBody2D:
		nearby_player = body
		print("Player is near the generator!")

func _on_body_exited(body):
	if body == nearby_player:
		nearby_player = null
		print("Player left the generator!")

func interact():
	if nearby_player == null:
		print("You are too far from the generator!")
		return

	if generator_activated:
		print("Generator is already running!")
		return

	if nearby_player.energy_count >= 3:
		nearby_player.energy_count -= 3
		generator_activated = true

		print("You used 3 energy cells!")
		print("Generator restored!")

		var objective_label = get_tree().get_first_node_in_group("objective_label")

		if objective_label:
			objective_label.text = "SHIP OBJECTIVES\n\nFind Energy Cells: 3/3\nRestore Generator: COMPLETE\nFind Escape Route: Unlocked"
	else:
		print("You need 3 energy cells!")
