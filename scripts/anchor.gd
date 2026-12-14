extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D):
	body.collected_anchors += 1
	animated_sprite_2d.animation = "collected"
	collision_shape_2d.set_deferred("disabled", true)
	queue_free()
