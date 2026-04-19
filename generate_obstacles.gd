@tool
extends EditorScript

func _run() -> void:
	print("Running obstacle generation script...")
	
	var root = EditorInterface.get_edited_scene_root()
	if not root:
		var open_scenes = EditorInterface.get_open_scene_roots()
		if open_scenes.size() > 0:
			root = open_scenes[0]
			
	if not root or root.name != "World":
		push_error("Please open 'world.tscn' in the editor before running this script.")
		return
		
	# --- Boundaries ---
	var boundaries_node = root.get_node_or_null("Boundaries")
	if not boundaries_node:
		boundaries_node = Node2D.new()
		boundaries_node.name = "Boundaries"
		root.add_child(boundaries_node)
		boundaries_node.set_owner(root)
	else:
		for child in boundaries_node.get_children():
			child.free()
			
	var walls = [
		{"name": "TopWall", "pos": Vector2(0, -1380), "size": Vector2(4240, 200)},
		{"name": "BottomWall", "pos": Vector2(0, 1380), "size": Vector2(4240, 200)},
		{"name": "LeftWall", "pos": Vector2(-2020, 0), "size": Vector2(200, 2560)},
		{"name": "RightWall", "pos": Vector2(2020, 0), "size": Vector2(200, 2560)}
	]
	
	for wall_data in walls:
		var wall = StaticBody2D.new()
		wall.name = wall_data.name
		wall.position = wall_data.pos
		boundaries_node.add_child(wall)
		wall.set_owner(root)
		
		var shape_node = CollisionShape2D.new()
		shape_node.name = "CollisionShape2D"
		var rect_shape = RectangleShape2D.new()
		rect_shape.size = wall_data.size
		shape_node.shape = rect_shape
		wall.add_child(shape_node)
		shape_node.set_owner(root)
		
	print("Created 4 boundary walls.")
	
	# --- Obstacle Replacement ---
	var obstacle = root.get_node_or_null("StaticBody2D")
	if obstacle:
		var color_rect = obstacle.get_node_or_null("ColorRect")
		if color_rect:
			color_rect.name = "ColorRect_old"
			color_rect.free()
			print("Removed old ColorRect.")
			
		var sprite = obstacle.get_node_or_null("Sprite2D")
		if not sprite:
			sprite = Sprite2D.new()
			sprite.name = "Sprite2D"
			sprite.texture = load("res://assets/tiles/town/tile_0070.png")
			sprite.scale = Vector2(4, 4)
			sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
			obstacle.add_child(sprite)
			sprite.set_owner(root)
			
		var col_shape = obstacle.get_node_or_null("CollisionShape2D")
		if col_shape:
			var rect_shape = RectangleShape2D.new()
			rect_shape.size = Vector2(64, 64)
			col_shape.shape = rect_shape
			print("Updated obstacle collision shape.")
			
		print("Obstacle successfully updated.")
	else:
		push_error("Could not find 'StaticBody2D' in the World scene.")
		
	print("Obstacles generation complete! Don't forget to save the scene (Ctrl+S / Cmd+S).")
