extends Object

const ZONE_HOME: Dictionary = {
	"position": Vector2(0, 600),
	"buildings": [
		{"asset_id": "house_small_brown_a", "offset": Vector2(-150, -80)},
		{"asset_id": "house_small_blue_a", "offset": Vector2(160, -100)},
	],
	"props": [],
}

const ZONE_WATERFRONT: Dictionary = {
	"position": Vector2(0, -800),
	"water_color": Color(0.27, 0.52, 0.71, 0.75),
	"water_polygon": PackedVector2Array(-250, -60, 250, -60, 250, 80, -250, 80),
	"buildings": [],
	"props": [],
}

const ZONE_GROVE: Dictionary = {
	"position": Vector2(900, 0),
	"buildings": [],
	"props": [],
}
