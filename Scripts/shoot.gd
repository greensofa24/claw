extends StaticBody2D
var bullet_scene: PackedScene = preload("res://Scenes/bullet.tscn")

func _ready():
	for i in range(100000):
		await get_tree().create_timer(2.5).timeout
		var bullet = bullet_scene.instantiate()	
		get_tree().current_scene.add_child(bullet)
		bullet.position = Vector2(905, 440)
