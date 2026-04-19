@tool
extends StaticBody2D

const WorldAssetRegistry = preload("res://scripts/assets/world_asset_registry.gd")

@export var asset_id: String = "fence_h_a":
	set(value):
		asset_id = value
		_update_prop()

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	_update_prop()

func _update_prop() -> void:
	if not is_inside_tree():
		return
	if not sprite or not collision_shape:
		sprite = get_node_or_null("Sprite2D")
		collision_shape = get_node_or_null("CollisionShape2D")
	if not sprite or not collision_shape:
		return
	var data := WorldAssetRegistry.get(asset_id)
	if data.is_empty():
		return
	var shape = collision_shape.shape as RectangleShape2D
	if not shape:
		shape = RectangleShape2D.new()
		collision_shape.shape = shape
	sprite.region_rect = data.region_rect
	shape.size = data.collision_size
	collision_shape.position = data.collision_offset
