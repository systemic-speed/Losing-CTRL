class_name KeybindChanger extends Area2D

@export var color: Color = Color.WHITE

var keybinds: Keybinds

func _ready() -> void:
	self.color = color
	self.keybinds = InputManager.bind_types.get(color, InputManager.default_binds)
	modulate = color


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		InputManager.set_bindings(self.keybinds, self.color)

