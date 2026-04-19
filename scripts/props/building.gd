extends StaticBody2D

const WorldAssetRegistry = preload("res://scripts/assets/world_asset_registry.gd")

@export var asset_id: String = "house_small_brown_a"

@onready var _sprite := $Sprite2D
@onready var _collision := $CollisionShape2D

func _ready() -> void:
	var data := WorldAssetRegistry.get(asset_id)
	if data.is_empty():
		return
	_sprite.region_rect = data.region_rect
	var shape := RectangleShape2D.new()
	shape.size = data.collision_size
	_collision.shape = shape
	_collision.position = data.collision_offset
