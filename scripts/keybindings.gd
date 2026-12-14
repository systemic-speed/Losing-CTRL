class_name Keybinds
extends RefCounted

var left: Array[Key]
var right: Array[Key]
var jump: Array[Key]
var dash: Array[Key]
var anchor: Array[Key]

func _init(keys_left: Array[Key], keys_right: Array[Key], keys_jump: Array[Key], keys_dash: Array[Key], key_anchor: Array[Key]) -> void:
	self.left = keys_left
	self.right = keys_right
	self.jump = keys_jump
	self.dash = keys_dash
	self.anchor = key_anchor

func new(keys_left: Array[Key], keys_right: Array[Key], keys_jump: Array[Key], keys_dash: Array[Key], key_anchor: Array[Key]):
	self._init(keys_left, keys_right, keys_jump, keys_dash, key_anchor)
	
func apply_binds():
	var binds := {
		"left": self.left,
		"right": self.right,
		"jump": self.jump,
		"dash": self.dash,
		"anchor": self.anchor
	} 
	
	for action_name in binds.keys():
		if not InputMap.has_action(action_name):
			InputMap.add_action(action_name)
		else:
			InputMap.action_erase_events(action_name)
			
		for keycode: Key in binds[action_name]:
			var event := InputEventKey.new()
			event.physical_keycode = keycode
			InputMap.action_add_event(action_name, event)
			
