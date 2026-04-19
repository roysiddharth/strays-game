extends StaticBody2D

@export var dialogue_lines: Array[String] = ["Hey there, pup.", "Lovely day for a walk, isn't it?", "..."]

@onready var _prompt := $Prompt
@onready var _area := $InteractionArea

var _player_nearby: bool = false

func _ready() -> void:
	_prompt.visible = false
	_area.body_entered.connect(_on_body_entered)
	_area.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		_player_nearby = true
		_prompt.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		_player_nearby = false
		_prompt.visible = false

func _unhandled_input(event: InputEvent) -> void:
	if not _player_nearby or WorldState.dialogue_open:
		return
	if event is InputEventKey and event.keycode == KEY_E and event.pressed:
		DialogueBox.open(dialogue_lines)
