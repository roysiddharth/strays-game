extends Node2D

const WorldZoneRecipes = preload("res://scripts/world/world_zone_recipes.gd")
const BUILDING_SCENE := preload("res://scenes/props/Building.tscn")
const PROP_SCENE := preload("res://scenes/props/Prop.tscn")

const WATERFRONT_POS := Vector2(0, -800)
const SAGE_GROVE_POS := Vector2(900, 0)

func _ready() -> void:
	_build_zones()
	WorldState.start_game()
	WorldState.zone_triggered.connect(_on_zone_triggered)
	_set_objective(WATERFRONT_POS)

func _build_zones() -> void:
	_build_home_zone()
	_build_waterfront_zone()
	_build_grove_zone()

func _build_home_zone() -> void:
	var recipe := WorldZoneRecipes.ZONE_HOME
	var zone := Node2D.new()
	zone.name = "HomeZone"
	zone.position = recipe.position
	add_child(zone)
	for b in recipe.buildings:
		var bldg := BUILDING_SCENE.instantiate()
		bldg.asset_id = b.asset_id
		bldg.position = b.offset
		zone.add_child(bldg)
	for p in recipe.props:
		var prop := PROP_SCENE.instantiate()
		prop.asset_id = p.asset_id
		prop.position = p.offset
		zone.add_child(prop)

func _build_waterfront_zone() -> void:
	var recipe := WorldZoneRecipes.ZONE_WATERFRONT
	var zone := Node2D.new()
	zone.name = "WaterfrontZone"
	zone.position = recipe.position
	add_child(zone)
	var water := Polygon2D.new()
	water.name = "WaterArea"
	water.color = recipe.water_color
	water.polygon = recipe.water_polygon
	zone.add_child(water)
	for b in recipe.buildings:
		var bldg := BUILDING_SCENE.instantiate()
		bldg.asset_id = b.asset_id
		bldg.position = b.offset
		zone.add_child(bldg)
	for p in recipe.props:
		var prop := PROP_SCENE.instantiate()
		prop.asset_id = p.asset_id
		prop.position = p.offset
		zone.add_child(prop)

func _build_grove_zone() -> void:
	var recipe := WorldZoneRecipes.ZONE_GROVE
	var zone := Node2D.new()
	zone.name = "SageGrove"
	zone.position = recipe.position
	add_child(zone)
	for b in recipe.buildings:
		var bldg := BUILDING_SCENE.instantiate()
		bldg.asset_id = b.asset_id
		bldg.position = b.offset
		zone.add_child(bldg)
	for p in recipe.props:
		var prop := PROP_SCENE.instantiate()
		prop.asset_id = p.asset_id
		prop.position = p.offset
		zone.add_child(prop)

func _set_objective(target: Vector2) -> void:
	WorldState.objective_target = target
	WorldState.objective_active = true
	WorldState.objective_set.emit(target)

func _on_zone_triggered(event_name: String) -> void:
	match event_name:
		"north_trigger":
			pass  # Phase C
		"grove_trigger":
			pass  # Phase D
