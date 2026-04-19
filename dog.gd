extends CharacterBody2D

const SPEED = 300.0

@onready var anim = $AnimatedSprite2D

var _last_dir := Vector2.RIGHT
var _bob_time := 0.0

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta):
	if WorldState.dialogue_open:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var direction = Vector2.ZERO
	if Input.is_action_pressed("ui_right"): direction.x += 1
	if Input.is_action_pressed("ui_left"):  direction.x -= 1
	if Input.is_action_pressed("ui_down"):  direction.y += 1
	if Input.is_action_pressed("ui_up"):    direction.y -= 1

	velocity = direction.normalized() * SPEED
	move_and_slide()

	if direction != Vector2.ZERO:
		_last_dir = direction
		_bob_time += delta * 8.0
		anim.position.y = sin(_bob_time) * 3.0
		anim.play("walk")
		if _last_dir.x < 0:
			anim.flip_h = true
		elif _last_dir.x > 0:
			anim.flip_h = false
	else:
		anim.position.y = lerp(anim.position.y, 0.0, delta * 10.0)
		anim.play("idle")
