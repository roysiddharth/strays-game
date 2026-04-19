@tool
extends EditorScript

func _run() -> void:
	print("Running floor generation script...")
	
	# 1. Get the current edited scene root (Use EditorInterface for Godot 4+)
	var root = EditorInterface.get_edited_scene_root()
	
	# Fallback if Script Editor stole focus
	if not root:
		var open_scenes = EditorInterface.get_open_scene_roots()
		if open_scenes.size() > 0:
			root = open_scenes[0]
			
	print("Found scene root: ", root.name if root else "null")
	if not root or root.name != "World":
		push_error("Please open 'world.tscn' in the editor before running this script.")
		return
		
	# 2. Find the Ground TileMapLayer
	var ground_layer: TileMapLayer = root.get_node_or_null("Ground")
	if not ground_layer:
		push_error("Could not find a node named 'Ground' of type TileMapLayer.")
		return
		
	print("Found Ground TileMapLayer.")
	
	# 3. Ensure it has a TileSet
	if not ground_layer.tile_set:
		push_error("Ground layer has no TileSet configured.")
		return
		
	var tile_set = ground_layer.tile_set
	var source_id = 0
	
	# 4. Grab the AtlasSource and ensure the target tile is actually created in the resource
	var atlas_source: TileSetAtlasSource = tile_set.get_source(source_id) as TileSetAtlasSource
	if atlas_source:
		var target_coord = Vector2i(0, 0)
		if not atlas_source.has_tile(target_coord):
			print("Creating tile at (0,0) in atlas...")
			atlas_source.create_tile(target_coord)
	else:
		push_error("TileSet source 0 is not an atlas source.")
		return
	
	print("Painting floor...")
	
	# 5. Define the area to paint
	var map_width = 60
	var map_height = 40
	var start_x = -30
	var start_y = -20
	
	# 6. Clear existing tiles just in case
	ground_layer.clear()
	
	# 7. Loop through the grid and set cells
	for x in range(start_x, start_x + map_width):
		for y in range(start_y, start_y + map_height):
			var cell_pos = Vector2i(x, y)
			ground_layer.set_cell(cell_pos, source_id, Vector2i(0, 0))
			
	print("Floor generation complete!")
	print("Don't forget to save the scene (Ctrl+S or Cmd+S).")
