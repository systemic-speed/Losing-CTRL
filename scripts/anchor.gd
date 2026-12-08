extends Area2D

@export var orb_color: Color = Color.WHITE
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.modulate = orb_color
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D):
	if body.has_method("change_scarf_color"):
		body.change_scarf_color(orb_color)
	queue_free()
