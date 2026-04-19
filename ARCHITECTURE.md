# Architecture

## Scenes

| Scene | Purpose |
|-------|---------|
| `world.tscn` | Main game world — three zones, dog, camera, all triggers and props |
| `scenes/ui/TitleScreen.tscn` | Title screen, press Enter → world.tscn |
| `scenes/ui/EndScreen.tscn` | Autoloaded CanvasLayer, reads sage_choice, blocks input |
| `scenes/ui/DialogueBox.tscn` | Autoloaded CanvasLayer, linear and branching dialogue |
| `scenes/ui/HUD.tscn` | Autoloaded CanvasLayer, day label + Compass widget |
| `scenes/ui/Compass.tscn` | Ring + needle UI, rotates toward objective_target |
| `scenes/npc/NpcAnimal.tscn` | Generic NPC with Area2D interaction range (kept for reuse) |
| `scenes/npc/CatSage.tscn` | Spawnable cat sage, 8-frame walk animation, triggers branching dialogue |
| `scenes/triggers/StoryTrigger.tscn` | One-shot Area2D trigger (v0, kept for reference) |
| `scenes/triggers/ZoneTrigger.tscn` | Wide Area2D, fires named event via WorldState signal |
| `scenes/props/Lever.tscn` | Interactable lever, locked until HiddenSection visited |
| `scenes/props/HiddenSection.tscn` | Subtle floor Area2D, activates lever on enter |
| `scenes/props/Prop.tscn` | Generic decorative prop with sprite |
| `scenes/props/Building.tscn` | Reusable building, `@export region_rect` + `collision_size`, configured in `_ready()` |

## Scripts

| Script | Attached to | Purpose |
|--------|-------------|---------|
| `dog.gd` | Dog (CharacterBody2D) | Movement, animation, interaction input |
| `scripts/systems/world_state.gd` | Autoload | All game state: day, dialogue_open, lever, sage_choice, objective |
| `scripts/ui/dialogue_box.gd` | DialogueBox | Linear and branching dialogue, choice rendering |
| `scripts/ui/end_screen.gd` | EndScreen | Reads sage_choice, shows one of 3 ending texts |
| `scripts/ui/hud.gd` | HUD | Day counter + compass integration |
| `scripts/ui/compass.gd` | Compass | Needle rotation, wild mode, text pop |
| `scripts/ui/title_screen.gd` | TitleScreen | Press Enter → change scene |
| `scripts/npc/npc_animal.gd` | NpcAnimal | Proximity detection, dialogue data |
| `scripts/npc/cat_sage.gd` | CatSage | Spawn behavior, opens branching dialogue |
| `scripts/triggers/story_trigger.gd` | StoryTrigger | body_entered → advance_day + trigger_ending |
| `scripts/triggers/zone_trigger.gd` | ZoneTrigger | body_entered → emit named event on WorldState |
| `scripts/props/lever.gd` | Lever | Locked/activated/pulled states, spawns CatSage |
| `scripts/props/hidden_section.gd` | HiddenSection | body_entered → lever_activated = true |
| `scripts/props/building.gd` | Building | Applies exported region_rect and collision_size to Sprite2D and CollisionShape2D |
| `scripts/world/world.gd` | World | Zone constants + `_build_zones()`, sets initial objective, wires zone trigger events |

## World layout (three zones)

`world.tscn` is a skeleton. All zone content is built at runtime by `world.gd._build_zones()`.

```
world.tscn (skeleton)
  Ground (TileMapLayer) — grass tiles
  Dog (CharacterBody2D) — spawns at (0, 600)
    AnimatedSprite2D
    CollisionShape2D
    Camera2D
  Boundaries (StaticBody2D group) — world edges
  SpawnPoint (Node2D) — CatSage mount point at (900, 0)

Built at runtime by world.gd:
  HomeZone (Node2D) at (0, 600)
    Building × 2 (Building.tscn instances)
  WaterfrontZone (Node2D) at (0, -800)
    WaterArea (Polygon2D)
  SageGrove (Node2D) at (900, 0)
    Lever, HiddenSection (Phase E)
  NorthTrigger, GroveTrigger (Phase C/D)
  CatSage (spawned by lever.gd at runtime)
```

## WorldState variables

```gdscript
# Existing
var day: int = 1
var dialogue_open: bool = false

# New — Three-Zone Journey
var lever_activated: bool = false
var lever_pulled: bool = false
var sage_choice: int = -1
var objective_target: Vector2
var objective_active: bool = false

signal day_changed(new_day: int)
signal game_over
signal game_started
signal objective_set(target: Vector2)
signal objective_nearby
```

## Key conventions

- Signals for all cross-node communication — no direct node references across scenes
- `@export` for all tunable values (dialogue lines, trigger event names, positions)
- All UI in CanvasLayer autoloads (DialogueBox, HUD, EndScreen)
- `world_state.gd` is the single source of truth for all game state
- CatSage is spawned at runtime by `lever.gd`, not pre-placed in the scene
