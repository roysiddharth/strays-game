---
name: godot-world-building-systems
description: >
  Use this skill when building or laying out worlds in a Godot 4.x 2D project —
  including TileMap/TileMapLayer setup, physics collision layers, autotile terrain
  configuration, reusable scene design (NPC.tscn, Building.tscn), WorldState
  autoload patterns, Area2D story triggers, and level-building workflows.
  Invoke when the user asks how to structure a level, set up tiles, wire up
  interactions, or avoid common Godot 4 world-building pitfalls.
---

# Godot 4.x World-Building Systems

## Mental Model

Three layers work together in every Godot world:

- **Data and logic** — scripts, resources, exported variables
- **Objects in the world** — nodes and instanced scenes
- **Large-scale layout** — TileMapLayer and level scenes

Know what each layer owns. Don't mix responsibilities.

### Core definitions

| Term | What it is |
|---|---|
| **Node** | One object or component (Sprite2D, CollisionShape2D, Area2D) |
| **Scene** | A saved, reusable tree of nodes (.tscn file) |
| **Script** | Behavior attached to a node or scene root (.gd file) |
| **TileSet** | Library of tile definitions (textures, collision shapes, terrain rules) |
| **TileMapLayer** | A single grid-painted layer using a TileSet — use one node per layer |

> **Godot 4.3+**: `TileMap` is deprecated. Use `TileMapLayer` nodes instead — one node per layer. See `./tilemap-setup.md`.

---

## When to Use a Tile vs a Scene

| Use **Tile** | Use **Scene** |
|---|---|
| Ground, walls, paths | House, tree with collision, chest |
| Repeated static surface | Interactive or animated object |
| Autotileable terrain pattern | Has script logic (door, NPC, trigger) |
| Part of large structural layout | Larger than one tile in a meaningful way |
| No behavior needed | Should be reused as a parameterized chunk |

The scalable rule: **tiles for the skeleton, scenes for the chunks, scripts for behavior**.

---

## Semantic Layer Structure

Organize TileMapLayer nodes by meaning, not just visuals:

```
Level.tscn
├── GroundLayer       (TileMapLayer) — walkable surfaces
├── WallLayer         (TileMapLayer) — blocks movement, has collision
├── DetailLayer       (TileMapLayer) — visual only, no collision
├── Props             (Node2D)
│   ├── TreeLarge     (instanced TreeLarge.tscn)
│   └── RockGroupA    (instanced RockGroupA.tscn)
├── Interactables     (Node2D)
│   ├── Chest         (instanced Chest.tscn)
│   └── StoryTrigger  (instanced StoryTrigger.tscn)
└── NPCs              (Node2D)
    └── Villager      (instanced NPC.tscn)
```

---

## Level-Building Workflow

Work in passes. Each pass has one purpose.

1. **Block out** — TileMapLayer for walkable ground, walls, water. Shape first, beauty later.
2. **Structural modules** — Instance building, bridge, and rock scenes on top of the tilemap.
3. **Decoration** — Place prop scenes (grass clumps, signs, lamps). Break repetition.
4. **Interactions** — Wire Area2D triggers, dialogue, doors. Make it respond to the player.
5. **Polish variation** — Swap repeated tiles for alternates, add landmarks, unique hero areas.

---

## Project Folder Structure

```
res://
  scenes/
    player/       PlayerDog.tscn
    npc/          NPC.tscn
    world/        Level01.tscn
    ui/           DialogueBox.tscn
    triggers/     StoryTrigger.tscn
    props/        TreeLarge.tscn, RockGroupA.tscn
    buildings/    Building.tscn
  scripts/
    player/       player_dog.gd
    npc/          npc.gd
    world/        world_state.gd
    systems/      story_trigger.gd
  assets/
    sprites/
    tiles/
  data/
```

---

## Detailed References

- `./tilemap-setup.md` — TileMapLayer setup, physics layers, autotile terrain, collision naming
- `./reusable-scenes.md` — NPC.tscn and Building.tscn structures, GDScript templates, @export patterns
- `./interaction-systems.md` — StoryTrigger, Area2D patterns, WorldState autoload
- `./common-pitfalls.md` — 12 pitfalls with fixes (silent failures, deprecated APIs, performance)
