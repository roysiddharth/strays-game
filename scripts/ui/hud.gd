extends CanvasLayer

@onready var _day_label := $DayLabel

func _ready() -> void:
	visible = false
	WorldState.game_started.connect(_on_game_started)
	WorldState.day_changed.connect(_on_day_changed)

func _on_game_started() -> void:
	visible = true
	_update_label()

func _on_day_changed(_new_day: int) -> void:
	_update_label()

func _update_label() -> void:
	_day_label.text = "Day %d" % WorldState.day
