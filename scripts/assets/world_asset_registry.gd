extends Object

const ASSETS: Dictionary = {
	"house_brown_a": {
		"region_rect": Rect2(0, 64, 48, 64),
		"collision_size": Vector2(192, 128),
		"collision_offset": Vector2(0, 64),
		"category": "building",
	},
	"house_blue_a": {
		"region_rect": Rect2(48, 64, 48, 64),
		"collision_size": Vector2(192, 128),
		"collision_offset": Vector2(0, 64),
		"category": "building",
	},
	"house_small_brown_a": {
		"region_rect": Rect2(0, 48, 64, 48),
		"collision_size": Vector2(64, 48),
		"collision_offset": Vector2.ZERO,
		"category": "building",
	},
	"house_small_blue_a": {
		"region_rect": Rect2(64, 48, 48, 48),
		"collision_size": Vector2(48, 48),
		"collision_offset": Vector2.ZERO,
		"category": "building",
	},
	"fence_h_a": {
		"region_rect": Rect2(144, 112, 16, 16),
		"collision_size": Vector2(64, 32),
		"collision_offset": Vector2(0, 16),
		"category": "blocker",
	},
	"fence_v_a": {
		"region_rect": Rect2(176, 80, 16, 16),
		"collision_size": Vector2(32, 64),
		"collision_offset": Vector2.ZERO,
		"category": "blocker",
	},
	"tree_small_a": {
		"region_rect": Rect2(96, 64, 32, 48),
		"collision_size": Vector2(16, 16),
		"collision_offset": Vector2(0, 16),
		"category": "prop",
	},
	"tree_cluster_a": {
		"region_rect": Rect2(128, 64, 48, 48),
		"collision_size": Vector2(24, 16),
		"collision_offset": Vector2(0, 16),
		"category": "prop",
	},
	"bush_small_a": {
		"region_rect": Rect2(160, 64, 16, 16),
		"collision_size": Vector2(12, 8),
		"collision_offset": Vector2(0, 4),
		"category": "prop",
	},
	"reeds_a": {
		"region_rect": Rect2(176, 64, 16, 16),
		"collision_size": Vector2(8, 8),
		"collision_offset": Vector2.ZERO,
		"category": "prop",
	},
}

static func get(id: String) -> Dictionary:
	if not ASSETS.has(id):
		push_error("WorldAssetRegistry: unknown asset id '%s'" % id)
		return {}
	return ASSETS[id]
