extends CharacterBody2D
signal coins_changed(total: int)


const SPEED = 300.0
const JUMP_VELOCITY = -600.0

# How much each carried coin weakens the player.
const SPEED_LOSS_PER_COIN = 20.0
const JUMP_LOSS_PER_COIN = 60.0

# Falling below this height restarts the level.
const FALL_LIMIT = 1000.0

const COIN_SCENE = preload("res://scenes/coin.tscn")

var coins := 0
@onready var sprite := $AnimatedSprite2D

func add_coin() -> void:
	coins += 1
	coins_changed.emit(coins)
	$CoinSound.play()

func drop_coin() -> void:
	if coins <= 0:
		return
	coins -= 1
	coins_changed.emit(coins)
	$DropSound.play()

	var behind := 60
	if not sprite.flip_h:
		behind = -60

	var coin := COIN_SCENE.instantiate()
	coin.position = position + Vector2(-40 + behind, -87)
	get_parent().add_child(coin)
		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		# Up is negative, so adding makes the jump weaker.
		velocity.y = JUMP_VELOCITY + coins * JUMP_LOSS_PER_COIN
		$JumpSound.play()

	if Input.is_action_just_pressed("drop_coin"):
		drop_coin()
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * (SPEED - coins * SPEED_LOSS_PER_COIN)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true

	# Pick the animation
	if not is_on_floor():
		sprite.play("jump")
	elif direction:
		sprite.play("run")
	else:
		sprite.play("idle")

	if position.y > FALL_LIMIT:
		get_tree().reload_current_scene()
