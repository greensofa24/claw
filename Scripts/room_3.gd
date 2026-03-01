extends Room

func _ready():
	globals.spawnpoint = Vector2(700, 570)
	load_room()
	$Node3.position = Vector2(1000, 1000)
	$Node5.position = Vector2(1000, 1000)
	$Player.JUMP_VELOCITY = -500
	$Player.SPEED = 400
