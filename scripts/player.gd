extends CharacterBody2D

@onready var player_sprite: AnimatedSprite2D = $PlayerSprite
@onready var scarf_sprite: AnimatedSprite2D = $ScarfSprite

const SPEED = 300.0
const JUMP_VELOCITY = -450.0
const DASH_SPEED = 600.0
const DASH_DURATION = 0.2

var is_dashing := false
var dash_direction := 1.0
var collected_anchors := 0
var last_checkpoint = self.global_position
var num_deaths = 0

func _ready() -> void:
	InputManager.change_scarf_color.connect(change_scarf_col)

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
			
		if Input.is_action_just_pressed("anchor"):
			on_use_anchor()

		if Input.is_action_just_pressed("anchor_checkpoint"):
			collected_anchors -= 1
			get_back_to_checkpoint()
			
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

func on_use_anchor():
	if collected_anchors > 0:
		collected_anchors -= 1
	InputManager.set_bindings(InputManager.default_binds, Color.WHITE)
	
func collect_anchor(global_pos: Vector2):
	collected_anchors += 1
	last_checkpoint = global_pos

func get_back_to_checkpoint():
	self.global_position = last_checkpoint

func die():
	get_back_to_checkpoint()
	num_deaths += 1

func change_scarf_col(color: Color):
	scarf_sprite.modulate = color

## STUFF WORKS!!!!
## small note: almost all the fires you will ever need are at F6, ig??
