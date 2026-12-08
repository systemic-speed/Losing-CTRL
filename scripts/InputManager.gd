extends Node

const Keybindings = preload("res://scripts/keybindings.gd")

var default_binds := Keybindings.new(
	[KEY_A, KEY_LEFT],   # left
	[KEY_D, KEY_RIGHT],  # right
	[KEY_UP, KEY_W],  # jump
	[KEY_SHIFT, KEY_K]   # dash
)

var current_binds: Keybindings



func _ready() -> void:
	set_bindings(default_binds)

func set_bindings(new_binds: Keybindings) -> void:
	current_binds = new_binds
	current_binds.apply_binds()
