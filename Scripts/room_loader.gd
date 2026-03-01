class_name Room
extends Node2D

var player_scene: PackedScene = preload("res://Scenes/player.tscn")
var tile_scene: PackedScene = preload("res://Scenes/tile.tscn")
var spike_scene: PackedScene = preload("res://Scenes/spike.tscn")
var platform_scene: PackedScene = preload("res://Scenes/platform.tscn")
var booster_scene: PackedScene = preload("res://Scenes/booster.tscn")
var checkpoint_scene: PackedScene = preload("res://Scenes/checkpoint.tscn")
var moving_scene: PackedScene = preload("res://Scenes/moving platform.tscn")
var room_width: int = 36
var room_height: int = 20
var room_data: Array = []

var player_instance: Node2D

func spawn_player():
	player_instance = player_scene.instantiate()
	add_child(player_instance)
	player_instance.global_position = globals.spawnpoint

func set_player_position(grid_x: int, grid_y: int):
	player_instance.global_position = Vector2(grid_x, grid_y)

func add_tile(x: float, y: float, type: String = "tile", angle: int = 0):
	room_data.append({
		"x": x,
		"y": y,
		"type": type,
		"angle": angle
	})

func load_tiles():
	for data in room_data:
		var tile
		match data["type"]:
			"tile":
				tile = tile_scene.instantiate()
			"spike":
				tile = spike_scene.instantiate()
			"platform":
				tile = platform_scene.instantiate()
			"booster":
				tile = booster_scene.instantiate()
			"checkpoint":
				tile = checkpoint_scene.instantiate()
			"moving":
				tile = moving_scene.instantiate()
		tile.position = Vector2(data["x"], data["y"]) * 32
		tile.rotation_degrees = data["angle"]
		add_child(tile)

var room_size_x = float(room_width * 32)
var room_size_y = float(room_height * 32)

func load_room():
	var viewport_size = get_viewport_rect().size

	var x_scale = viewport_size.x / room_size_x
	var y_scale = viewport_size.y / room_size_y

	var camera_scale = min(x_scale, y_scale)

	$Camera2D.global_position = Vector2(room_size_x / 2, room_size_y / 2 + (36 - room_width) * 9)
	$Camera2D.zoom = Vector2(camera_scale, camera_scale)
	load_tiles()
	spawn_player()

func add_floor():
	for i in range(room_width):
		add_tile(i, room_height - 1)

func transition(dir = 1):
	$Player.can_move = false
	for i in range(43):
		await get_tree().create_timer(0.01).timeout
		var increase = pow(i, 2) / 20 * dir
		$Camera2D.global_position = Vector2(room_size_x / 2, room_size_y / 2 + (36 - room_width) * 9 - increase * 7)  
		#var next_room: PackedScene = load("res://Scenes/room" + str(int(get_tree().current_scene.name.replace("room", ""))))
		#print("res://Scenes/room" + str(int(get_tree().current_scene.name.replace("room", "")) + 1))
	$Player.can_move = true
