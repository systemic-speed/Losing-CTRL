extends Node

const Keybindings = preload("res://scripts/keybindings.gd")

signal change_scarf_color(color: Color)

var default_binds := Keybindings.new(
	[KEY_A, KEY_LEFT],   # left
	[KEY_D, KEY_RIGHT],  # right
	[KEY_W, KEY_UP],  # jump
	[KEY_SHIFT],  # dash
	[KEY_Q, KEY_1] # use an anchor
)

var bind_types: Dictionary = {Color.RED: Keybindings.new([KEY_D], [KEY_A], [KEY_S], [KEY_SHIFT], [KEY_Q]),
							Color.PURPLE: Keybindings.new([KEY_Z], [KEY_C], [KEY_S], [KEY_SHIFT], [KEY_A]),
							Color.BLUE: Keybindings.new([KEY_S], [KEY_F], [KEY_E], [KEY_TAB], [KEY_W]),
							Color.BLACK: Keybindings.new([KEY_KP_4], [KEY_KP_6], [KEY_KP_8], [KEY_KP_9], [KEY_KP_7])}

# People will hate black
# for anyone who wants to use black properly, turn off numlock

#default will have arrow keys, non default will not

# if you use B and /, I will find you 

var current_binds: Keybindings

func _ready() -> void:
	set_bindings(default_binds, Color.WHITE)

func set_bindings(new_binds: Keybindings, new_scarf_color: Color) -> void:
	current_binds = new_binds
	current_binds.apply_binds()
	change_scarf_color.emit(new_scarf_color)
