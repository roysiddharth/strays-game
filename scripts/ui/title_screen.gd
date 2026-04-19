extends CanvasLayer

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.keycode == KEY_ENTER and event.pressed:
		get_tree().change_scene_to_file("res://world.tscn")
