
extends Area2D

var nearby_player = null

func _on_body_entered(body):
	if body is CharacterBody2D:
		nearby_player = body
		print("Player is near the campfire!")

func _on_body_exited(body):
	if body == nearby_player:
		nearby_player = null
		print("Player left the campfire!")


func interact():
	if nearby_player == null:
		print("You are too far from the campfire!")
		return

	if nearby_player.wood_count >= 5:
		nearby_player.wood_count -= 5

		var game_ui = nearby_player.get_node_or_null("HUD/GameUI")
		if game_ui:
			game_ui.refresh_inventory()

		print("You used 5 wood!")
		print("You warmed yourself by the campfire!")

		var abduction = get_tree().get_first_node_in_group("abduction_manager")

		if abduction:
			abduction.start_abduction_timer()
	else:
		print("You need 5 wood to use the campfire!")
