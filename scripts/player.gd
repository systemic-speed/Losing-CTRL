extends CharacterBody2D

@onready var player_sprite: AnimatedSprite2D = $PlayerSprite
@onready var scarf_sprite: AnimatedSprite2D = $ScarfSprite

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const DASH_SPEED = 600.0
const DASH_DURATION = 0.2

var is_dashing := false
var dash_direction := 1.0

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("dash") and not is_dashing:
		start_dash()

	if is_dashing:
		velocity.x = dash_direction * DASH_SPEED
		velocity.y = 0.0
	else:
		if not is_on_floor():
			velocity += get_gravity() * delta

		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			player_sprite.play("jump")
			
		# IT WORKS!!!!!!!!!!!!
		if Input.is_action_just_pressed("ui_accept"):
			InputManager.set_bindings(InputManager.Keybindings.new([KEY_0], [KEY_1], 
			[KEY_2], [KEY_3]))
			
		var direction := Input.get_axis("left", "right")
		
		if direction != 0:
			velocity.x = direction * SPEED
			dash_direction = direction
			player_sprite.flip_h = direction < 0
			scarf_sprite.flip_h = direction < 0
			scarf_sprite.play("move")
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			scarf_sprite.play("idle")

	if not is_on_floor() and velocity.y > 0:
		scarf_sprite.play("fall")

	move_and_slide()
	update_animations()

func start_dash() -> void:
	is_dashing = true
	player_sprite.play("dash", 2.0)
	await get_tree().create_timer(DASH_DURATION).timeout
	is_dashing = false

func update_animations() -> void:
	if is_dashing:
		return
	
	if not is_on_floor():
		return

	if velocity.x != 0:
		player_sprite.play("walk")
	else:
		player_sprite.play("idle")
