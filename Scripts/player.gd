extends CharacterBody2D

var SPEED = 300.0
var JUMP_VELOCITY = -400.0
var can_move = true

func _ready():
	$Sprite2D.flip_h = true
	$CollisionPolygon2D.scale.x = -1
	$CollisionPolygon2D.position.x = 77
	$Area2D/CollisionShape2D.position.x = 62

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_pressed("ui_accept") and is_on_floor() and not $Area2D.is_colliding and can_move:
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction and can_move:
		if direction > 0:
			$Sprite2D.flip_h = true
			$CollisionPolygon2D.scale.x = -1
			$CollisionPolygon2D.position.x = 77
			$Area2D/CollisionShape2D.position.x = 62
		elif direction < 0:
			$Sprite2D.flip_h = false
			$CollisionPolygon2D.scale.x = 1
			$CollisionPolygon2D.position.x = 0
			$Area2D/CollisionShape2D.position.x = 15
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
