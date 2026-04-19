# TileMap Setup in Godot 4.x

## TileMap → TileMapLayer Migration

**Godot 4.3+**: `TileMap` is deprecated. Replace it with `TileMapLayer` nodes.

| Old (TileMap) | New (TileMapLayer) |
|---|---|
| One node, multiple layers via index | One `TileMapLayer` node per layer |
| `get_cell_source_id(layer, coords)` | `get_cell_source_id(Vector2i(x, y))` |
| `set_cell(layer, coords, ...)` | `set_cell(Vector2i(x, y), ...)` |
| Layer 0, 1, 2 via integer | Separate named nodes in scene tree |

**Migration steps:**
1. Replace each `TileMap` with multiple `TileMapLayer` nodes (one per logical layer)
2. Update any script references from `tile_map.get_cell_*(layer_int, ...)` to `tile_map_layer.get_cell_*(...)`
3. Assign the same TileSet resource to all TileMapLayer nodes that share tiles

---

## Physics Layer Setup (Two-Step — Both Required)

**Silent failure**: Adding a physics layer to TileSet but skipping step 2 produces zero collision with no error or warning.

### Step 1 — Add physics layer to TileSet resource

Project Settings → TileSet → Physics Layers → Add Element

Or in the TileSet Inspector: add a physics layer entry and assign collision_layer / collision_mask bits.

### Step 2 — Paint collision shapes onto tiles

1. Open TileSet editor
2. Switch to **Paint** mode (not Select)
3. Select the physics layer in the Paint Properties panel
4. Drag across tiles to auto-fill full-tile rectangles
5. For custom shapes: switch to Select mode, click tile, expand Physics section, draw polygon

**Verify in script:**
```gdscript
var count = tile_set.get_physics_layers_count()
if count == 0:
    push_warning("No physics layers configured on TileSet.")
```

---

## Collision Layer / Mask Naming Convention

Establish a naming convention at project start. Example:

| Layer bit | Name | Used by |
|---|---|---|
| 1 | terrain | TileMapLayer wall/ground collision |
| 2 | player | PlayerDog CharacterBody2D |
| 3 | npc | NPC CharacterBody2D |
| 4 | interactable | Area2D on chests, doors, triggers |

Set in Project Settings → Layer Names → 2D Physics.

**Rule**: A body detects something only when its `collision_mask` includes the target's `collision_layer` bit.

Example — player walks on terrain, enters interactable areas:
- Player `collision_layer` = 2, `collision_mask` = 1 + 4 (terrain + interactable)
- TileSet physics layer `collision_layer` = 1

---

## Autotile / Terrain Setup

Terrain autotiling lets Godot pick the correct transition tile automatically when you paint.

### Setup steps

1. Open TileSet editor → **Terrains** tab
2. Add a terrain set, choose **Match Corners and Sides** (top-down default) or **Match Corners** (for isometric)
3. Assign a terrain color/ID to each tile variant (grass-center, grass-top-edge, grass-corner, etc.)
4. Choose pattern type:
   - **Wang (16 tiles)**: sufficient for top-down games, fewer tiles needed
   - **Blob (47 tiles)**: more tile variants, smoother transitions, more art required
5. In TileMap: switch to **Terrain** paint mode and paint with terrain type — Godot selects correct tile automatically

### Tips

- For a believable top-down map, 3–4 terrain types (grass, dirt, water, stone) with Wang patterns is sufficient
- Use **Alternative Tiles** for visual variation without separate terrain definitions (rotated/flipped variants)
- Separate decoration details from terrain: put visual clutter on a DetailLayer (TileMapLayer with collision disabled)

---

## Multiple TileMapLayer Layers

Recommended layer stack for a 2D top-down game:

```
GroundLayer     — grass, dirt, water surfaces (collision optional)
WallLayer       — walls, cliffs, fences (collision enabled, physics layer = terrain)
DetailLayer     — visual overlays, decals, floor details (no collision)
```

Each TileMapLayer can have collision_enabled toggled independently in its Inspector.

For performance on large maps, use `VisibilityNotifier2D` or chunk-based loading — avoid a single 10,000×10,000 TileMapLayer in memory.
