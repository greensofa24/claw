extends Area2D

var is_colliding = false

func _on_body_entered(body: Node2D) -> void:
	if body.name != "Player":
		is_colliding = true

func _on_body_exited(body: Node2D) -> void:
	if body.name != "Player":
		is_colliding = false
