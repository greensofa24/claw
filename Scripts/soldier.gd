extends Area2D
var health = 3
var hat = preload("res://Sprites/hat.png")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		health -= 1
		if health == 2:
			get_tree().current_scene.set_player_position(420, 344)
			$"../../Node".position = Vector2(1000, 1000)
			$"../../Node3".position = Vector2(0, -100)
		elif health == 1:
			get_tree().current_scene.set_player_position(420, 180)
			$"../../Node3".position = Vector2(1000, 1000)
			$"../../Node5".position = Vector2(-170, -100)
		elif health == 0:
			$"../CollisionShape2D".set_deferred("disabled", true) 
			$"../StaticBody2D9/CollisionShape2D2".set_deferred("disabled", true)
			$CollisionShape2D2.set_deferred("disabled", true)
			$"../Sprite2D".texture = hat
