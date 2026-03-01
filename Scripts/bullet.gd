extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print(body.name)
	if body.name == "Player":
		get_tree().call_deferred("reload_current_scene" )

func _process(_delta: float) -> void:
	position += ($"../Player".position - position).normalized() * 3
	look_at($"../Player".position)

func _ready():
	await get_tree().create_timer(5).timeout
	queue_free()
