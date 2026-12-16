extends Area2D

func _on_body_entered(body):
	if body.has_method("collect_energy"):
		body.collect_energy()
		queue_free()
