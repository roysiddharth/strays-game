extends CanvasLayer

@onready var _label := $Panel/MessageLabel

func _ready() -> void:
	visible = false
	WorldState.game_over.connect(_on_game_over)

func _on_game_over() -> void:
	_label.text = "Day %d.\n\nYou wander home.\nThe neighborhood is quiet.\n\n— The End —" % WorldState.day
	visible = true
	WorldState.dialogue_open = true

func _unhandled_input(event: InputEvent) -> void:
	if visible and event is InputEventKey and event.pressed:
		get_viewport().set_input_as_handled()
