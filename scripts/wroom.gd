extends CharacterBody2D

const SPEED = 200
const TURN_SPEED = 3.0

func _physics_process(delta):
	var turn = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")

	rotation += turn * TURN_SPEED * delta
	velocity = Vector2.RIGHT.rotated(rotation) * SPEED
	move_and_slide()
