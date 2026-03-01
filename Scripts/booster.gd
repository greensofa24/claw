extends Area2D
var tick = 0

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.velocity.y = body.JUMP_VELOCITY * 1.25
	for i in range(10):
		await get_tree().create_timer(0.01).timeout
		body.velocity.y += body.JUMP_VELOCITY * 0.06
