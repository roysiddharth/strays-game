extends CanvasLayer

var _lines: Array = []
var _index: int = 0

@onready var _label := $Panel/DialogueLabel
@onready var _hint := $Panel/HintLabel

func open(lines: Array) -> void:
	_lines = lines
	_index = 0
	WorldState.dialogue_open = true
	visible = true
	_label.text = _lines[_index]

func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventKey and event.keycode == KEY_E and event.pressed:
		get_viewport().set_input_as_handled()
		_index += 1
		if _index >= _lines.size():
			_close()
		else:
			_label.text = _lines[_index]

func _close() -> void:
	visible = false
	WorldState.dialogue_open = false
