# Common Pitfalls in Godot 4.x World Building

## Silent Failures (No Error, Wrong Behavior)

### 1. Physics layer added but collision shapes not painted

**Symptom**: Player passes through walls or tiles. No error in output.
**Cause**: Physics layer defined in TileSet resource, but tiles have no collision polygons drawn.
**Fix**: TileSet editor → Paint mode → select your physics layer → drag across tiles to fill rectangles. Verify with:
```gdscript
assert(tile_set.get_physics_layers_count() > 0, "No physics layers on TileSet")
```

---

### 2. Collision layer/mask misalignment on Area2D

**Symptom**: `body_entered` never fires. No error.
**Cause**: Player's `collision_mask` doesn't include the bit that the Area2D's `collision_layer` is on.
**Fix**: Verify both sides. Player mask must include Area2D layer. Enable Debug → Visible Collision Shapes during playtest to see zones.

---

### 3. Exported array shared between scene instances

**Symptom**: Modifying one NPC's dialogue in-game affects all NPCs. Hard to reproduce.
**Cause**: `@export var dialog_lines: Array[String] = ["..."]` — all instances reference the same array object.
**Fix**:
```gdscript
func _ready() -> void:
    dialog_lines = dialog_lines.duplicate()
```

---

### 4. Area2D `body_entered` vs `area_entered` confusion

**Symptom**: Trigger fires for some objects but not others. No error.
**Cause**: `body_entered` detects `CharacterBody2D`/`RigidBody2D`. `area_entered` detects `Area2D`.
**Fix**: Use `body_entered` for player character. Use `area_entered` for other trigger zones.

---

## Deprecated / Wrong API

### 5. Using TileMap node in Godot 4.3+

**Symptom**: Deprecation warnings in output; inconsistent behavior with new features.
**Cause**: `TileMap` is deprecated as of Godot 4.3. The old multi-layer API no longer matches new documentation.
**Fix**: Migrate to `TileMapLayer` nodes (one per layer). Update script calls:

| Old | New |
|---|---|
| `tile_map.get_cell_source_id(0, coords)` | `layer_node.get_cell_source_id(Vector2i(x, y))` |
| `tile_map.set_cell(0, coords, src, atlas)` | `layer_node.set_cell(Vector2i(x, y), src, atlas)` |

---

## Performance

### 6. One giant TileMapLayer for a large world

**Symptom**: Frame rate drops; memory usage spikes on large maps.
**Cause**: Entire tilemap loaded and rendered regardless of camera position.
**Fix**: Split world into chunks (multiple TileMapLayer scenes loaded/unloaded by proximity). Use `VisibilityNotifier2D` to cull off-screen prop scenes. Godot 4.3+ includes occlusion culling — enable it in Project Settings.

### 7. Frequent `set_cell()` calls in `_process()`

**Symptom**: Stutter during gameplay when modifying tiles.
**Cause**: `set_cell()` is not designed for per-frame updates.
**Fix**: Batch tile changes outside of `_process()`. For destructible/dynamic objects, use separate `RigidBody2D` or `StaticBody2D` scenes instead of tile manipulation.

---

## Scene Structure

### 8. Giant monolithic level scene

**Symptom**: Scene is slow to load, hard to edit, unreadable in tree.
**Cause**: All objects placed as raw nodes in a single scene instead of instanced `.tscn` files.
**Fix**: Use instanced scenes for everything repeatable. Level scene should contain TileMapLayers and container nodes (`Props`, `NPCs`, `Interactables`) with instanced children.

### 9. get_parent() / get_node("../../...") chains

**Symptom**: Refactoring breaks references across unrelated files.
**Cause**: Scripts reaching outside their own subtree to find nodes.
**Fix**: Use signals to communicate upward. Use `@export` node references for known dependencies. Use autoloads for global state.

---

## Setup

### 10. Not assigning player to "player" group

**Symptom**: All Area2D triggers and NPC interaction checks silently fail.
**Cause**: `body.is_in_group("player")` returns false because the group was never assigned.
**Fix**: Select PlayerDog node → Node panel → Groups tab → add `player` group. Do this once; it persists in the scene.

### 11. Autoload freed accidentally

**Symptom**: Crash with "attempt to call function on a null instance" on WorldState references.
**Cause**: `WorldState.queue_free()` or `WorldState.free()` called somewhere.
**Fix**: Never free autoloads. They are managed by the engine and persist for the entire session.

### 12. Testing a sub-scene in isolation fails

**Symptom**: Scene works in full game, crashes when run as standalone (F6).
**Cause**: Script references an autoload or exported variable that only exists in the full scene context.
**Fix**: Guard autoload access: `if Engine.has_singleton("WorldState")`. Test sub-scenes independently as part of development to catch these early.
