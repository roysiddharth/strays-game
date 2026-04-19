extends Node

var day: int = 1
var dialogue_open: bool = false

var lever_activated: bool = false
var lever_pulled: bool = false
var sage_choice: int = -1
var objective_target: Vector2 = Vector2.ZERO
var objective_active: bool = false

signal day_changed(new_day: int)
signal game_over
signal game_started
signal objective_set(target: Vector2)
signal objective_nearby
signal zone_triggered(event_name: String)

func advance_day() -> void:
	day += 1
	day_changed.emit(day)

func trigger_ending() -> void:
	game_over.emit()

func start_game() -> void:
	game_started.emit()
