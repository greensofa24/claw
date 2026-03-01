extends Area2D
var activated = preload("res://Sprites/activated checkpoint.png")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		globals.spawnpoint = position
		$Sprite2D.texture = activated
