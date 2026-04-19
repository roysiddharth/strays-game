## Progress

| Phase | Status | Notes |
|---|---|---|
| A — World layout + state | In progress | Systems done. Asset/decorative pass remaining. |
| B — Compass | Not started | |
| C — North trigger | Not started | |
| D — SE approach | Not started | |
| E — Lever + hidden section | Not started | |
| F — Cat sage + endings | Not started | |

---

# Three-Zone Journey — Implementation Plan

## Overview

Single `world.tscn`, no scene changes. Three zones on one map connected by walking. One teleport (Zone 1 → Zone 2) done as instant reposition with a white screen flash.

---

## World Layout

```
         [WATERFRONT] (0, -800)
              ↑ north trigger (wide strip, ~500px wide)
              |
              |                    [SAGE'S GROVE] (900, 0)
              |                   ↗ SE — compass points here after clue
         [HOME] (0, 600)
```

Zones are ~1 screen apart. Enough walking to feel like a journey, not tedious.

---

## Game Flow (step by step)

1. Player spawns at Home. Compass appears, pointing north.
2. Player walks north. ~250px from north trigger: compass goes wild + text pop "Something stirs nearby…"
3. Player enters wide north trigger → instant teleport + white flash → DialogueBox shows cryptic clue: *"Seek the one who remembers, southeast where the reeds thin…"* → compass repoints SE toward Sage's Grove.
4. Player walks SE. ~250px from Grove: compass goes wild + text pop again.
5. Player enters Sage's Grove. Lever visible. E-key prompt shows but fails: *"It won't budge."*
6. Hidden floor section somewhere nearby (subtle tile/mark). Player walks onto it → `WorldState.lever_activated = true` → subtle visual change on lever.
7. Player returns to lever, presses E → CatSage spawns in front of lever → branching dialogue begins.
8. After dialogue ends → EndScreen loads, reads `WorldState.sage_choice` → shows one of 3 endings.

---

## New WorldState Variables

```gdscript
var lever_activated: bool = false
var lever_pulled: bool = false
var sage_choice: int = -1          # -1 = not yet spoken
var objective_target: Vector2      # world position compass points at
var objective_active: bool = false

signal objective_set(target: Vector2)
signal objective_nearby            # fires when player within ~250px of target
```

---

## New Scenes & Scripts

| Scene | Script | Purpose |
|---|---|---|
| `scenes/ui/Compass.tscn` | `scripts/ui/compass.gd` | HUD needle, always visible, goes wild near objective |
| `scenes/triggers/ZoneTrigger.tscn` | `scripts/triggers/zone_trigger.gd` | Wide Area2D, fires named event via WorldState signal |
| `scenes/props/Lever.tscn` | `scripts/props/lever.gd` | Locked until activated, E to pull |
| `scenes/props/HiddenSection.tscn` | `scripts/props/hidden_section.gd` | Subtle floor Area2D, activates lever on enter |
| `scenes/npc/CatSage.tscn` | `scripts/npc/cat_sage.gd` | Spawnable cat, 8-frame walk animation, starts dialogue |

**Modified files:**
- `world_state.gd` — add new vars/signals
- `dialogue_box.gd` — add choice node support
- `end_screen.gd` — read `sage_choice` for 3 endings
- `hud.gd` — add Compass to CanvasLayer
- `world.tscn` — full layout rebuild

---

## Compass UI

Built from existing assets:
- Outer ring: `assets/ui/minimap_ring_brown.png` (static)
- Needle: `assets/ui/minimap_arrow_a.png` (rotates toward `objective_target`)
- Text pop: `assets/ui/minimap_icon_exclamation_yellow.png` + Label "Something stirs nearby…"

Behavior:
- Normal: needle smoothly rotates toward objective world position
- Wild: within ~250px of target → rapid random spin + text pop appears
- After trigger fires: compass dims, no active objective until next one is set

---

## Compass System: How Direction Is Calculated

```gdscript
# In compass.gd _process():
var to_target = WorldState.objective_target - player.global_position
var angle = to_target.angle()
needle.rotation = angle
```

The needle is always in screen space (CanvasLayer), but points toward a world position — so we subtract player.global_position from objective_target to get the direction vector, then use `.angle()`.

---

## Branching Dialogue (Cat Sage)

3 beat points, 3 possible endings based on Beat 3 answer.

**Beat 1** — Cat: *"You don't remember me, do you."*
- A → "No. Should I?"
- B → "I remember something."

**Beat 2** — Cat: *"You were not always a stray."*
- A → "Then what was I?"
- B → "Maybe I prefer it this way."
- C → "It doesn't matter anymore."

**Beat 3 (final)** — Cat: *"What will you do now?"*
- A → "Go back." → `sage_choice = 0`
- B → "Keep wandering." → `sage_choice = 1`
- C → "Stay with you." → `sage_choice = 2`

---

## Three Endings (EndScreen)

| sage_choice | Ending text |
|---|---|
| 0 | *"You turned back toward the familiar. The scent of home — whatever home means now — pulled you forward. Some doors are worth reopening."* |
| 1 | *"You kept moving. Not lost, not found. Just present. The road ahead smelled like rain and possibility."* |
| 2 | *"You stayed. The sage said nothing more, but sat beside you as the light changed. Sometimes the search ends not with answers, but with company."* |

---

## Asset Mapping

| Need | Asset |
|---|---|
| Ground (grass) | `town/tile_0000.png` |
| Water tiles | `town/tile_0050.png`, `tile_0060.png`, `tile_0100.png` |
| Building facades | crop from `tilemap_packed.png` |
| Compass ring | `assets/ui/minimap_ring_brown.png` |
| Compass needle | `assets/ui/minimap_arrow_a.png` |
| Alert icon | `assets/ui/minimap_icon_exclamation_yellow.png` |
| Dialogue box bg | `assets/ui/panel_brown.png` |
| Choice buttons | `assets/ui/button_brown.png` |
| Cat (sage) | `assets/sprites/cat_walk.png` (8-frame strip) |
| Teleport effect | White ColorRect flash (no audio files available) |

---

## Build Phases

| Phase | Deliverable |
|---|---|
| A | `world_state.gd` expanded, zones built programmatically via `world.gd`, `Building.tscn` reusable scene, `world.tscn` skeleton — asset/decorative pass remaining |
| B | Compass scene + HUD integration, points north from spawn |
| C | ZoneTrigger (north) — teleport + white flash + clue dialogue + compass repoints SE |
| D | ZoneTrigger (SE) — wild spin + text pop on approach |
| E | Lever + HiddenSection — locked/unlock flow |
| F | CatSage spawn + branching dialogue + 3 endings in EndScreen |
