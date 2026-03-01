extends Room

func _ready():
	add_floor()
	add_tile(5, 17.7, "spike")
	add_tile(4, 14, "platform")
	add_tile(4.5, 12, "booster")
	add_tile(5, 14, "platform")
	add_tile(6, 12.6, "spike")

	add_tile(7, 14, "platform")
	add_tile(12, 17.7, "spike")
	add_tile(12, 15, "platform")
	add_tile(14, 15, "platform")
	add_tile(8, 5, "platform")
	add_tile(8.3, 3, "checkpoint")

	add_tile(17, 17, "platform")

	add_tile(22, 11, "platform")
	add_tile(24, 11, "platform")
	add_tile(23, 9.6, "spike")
	add_tile(26, 11, "platform")
	add_tile(28, 11, "platform")
	add_tile(30, 11, "platform")
	add_tile(32, 11, "platform")
	add_tile(34, 11, "platform")

	add_tile(27, 9, "platform")
	add_tile(27, 7.6, "spike")
	add_tile(28, 9, "platform")

	add_tile(23, 7, "platform")
	add_tile(25, 7, "platform")
	
	add_tile(31, 7, "platform")
	add_tile(33, 7, "platform")
	add_tile(35, 7, "platform")
	
	add_tile(28, 5, "platform")
	add_tile(29, 5, "platform")
	add_tile(31.2, 6.6, "spike", 180)

	add_tile(21, 3, "platform")
	add_tile(23, 3, "platform")
	add_tile(25, 3, "platform")

	add_tile(31, 3, "platform")
	add_tile(33, 3, "platform")
	add_tile(35, 3, "platform")

	add_tile(18, 2, "platform")
	
	add_tile(18, 0, "platform")

	load_room()


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
