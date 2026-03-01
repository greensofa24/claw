extends StaticBody2D

@export var offset = Vector2(0, -320)
@export var duration = 3.0

func _ready():
	start_tween()

func start_tween():
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops(1e30).set_parallel(false)
	tween.tween_property(self, "position", position + offset, duration / 2)
	tween.tween_property(self, "position", position, duration / 2)
