# Devlog

## 2026-04-18 — Project init + tracking setup

**Completed:**
- Player dog with arrow key movement, walk/idle animation, left/right flip
- Dog has CollisionShape2D and Camera2D
- World has TileMapLayer ground, 3 buildings, WaterBody, Bridge, boundary walls
- All obstacles block movement via StaticBody2D

**Set up today:**
- Created tracking files: README.md, CURRENT_GOAL.md, TASKS.md, ARCHITECTURE.md, DEVLOG.md
- Tightened 3-day plan documented in docs/3-day-plan-2026-04-18.md

**Remaining for vertical slice:**
- 4-directional animation, juice detail (Day 1 finish)
- NPC, dialogue box, day counter UI (Day 2)
- Story trigger, title screen, ending (Day 3)

**Next:** Day 2 — NPC scene, dialogue box, day counter UI

## 2026-04-18 — Day 1 complete

**Completed:**
- 4-directional animation: `_last_dir` tracks facing; up/down movement preserves last horizontal flip
- Movement bob: `_bob_time` drives `sin`-based vertical offset on `anim.position.y`, lerps back to 0 on idle
- Both changes are in `dog.gd` only — no new files

**Next:** Day 3 — story trigger, title screen, minimal ending

## 2026-04-18 — Day 2 complete

**Completed:**
- `world_state.gd` autoload: `day`, `dialogue_open`, `advance_day()`, `day_changed` signal
- `DialogueBox.tscn` + `dialogue_box.gd` autoloaded CanvasLayer: opens line array, advances on E, closes and clears flag
- `HUD.tscn` + `hud.gd` autoloaded CanvasLayer: top-left day counter, reacts to `day_changed`
- `NpcAnimal.tscn` + `npc_animal.gd`: StaticBody2D with Area2D range detection, "Press E" prompt, calls `DialogueBox.open()` on interact
- `dog.gd`: added `_ready()` with `add_to_group("player")`, blocks movement while `WorldState.dialogue_open`
- `project.godot`: WorldState, DialogueBox, HUD registered as autoloads
- `world.tscn`: NpcAnimal instance placed at (300, -200)

**Next:** Playtest, polish, or expand scope

## 2026-04-18 — New milestone: readable + deepened slice

**Context:** Core game loop is complete (title → explore → NPC → trigger → ending). Starting two parallel tracks: asset pass and gameplay deepening.

**Asset plan:**
- Source one consistent art pack (Kenney Tiny Town or similar)
- Replace all placeholder colored blocks with real sprites
- One type at a time: ground → buildings → NPC → props → water

**Gameplay deepening plan:**
- Day-aware NPC dialogue
- One player state variable (e.g. `found_bone`)
- Ending reflects player state
- Second interaction point

**Next:** Import assets, then ground tile first

## 2026-04-18 — Day 3 complete — vertical slice done

**Completed:**
- `world_state.gd`: added `game_over` signal and `trigger_ending()`
- `EndScreen.tscn` + `end_screen.gd`: autoloaded CanvasLayer (layer 20); connects to `game_over`, shows narrative text, blocks all input
- `StoryTrigger.tscn` + `story_trigger.gd`: one-shot Area2D at (-400, 300); fires `advance_day()` + `trigger_ending()` on player contact
- `TitleScreen.tscn` + `title_screen.gd`: dark title screen, press Enter transitions to world.tscn
- `project.godot`: main scene changed to TitleScreen, EndScreen added to autoloads

**Full game flow:** TitleScreen → world → explore → talk to NPC → walk to trigger zone → ending screen

## 2026-04-18 — World reset — starting richer slice

**Context:** Deliberately cleaned up world.tscn to a blank slate. The v0 flow (title → NPC → trigger → ending) is intentionally broken. All system scenes and scripts remain intact and working.

**Current world.tscn contents:**
- Dog (player) — working
- Ground TileMapLayer — placeholder tiles, no real sprites yet
- Boundary walls — working

**Not in world (scenes exist, not placed):**
- NpcAnimal
- StoryTrigger

**Goal:** Rebuild the world richer and more intentional — real tiles, real layout, real sprites — before rewiring the game flow.

**Next:** Lay real ground tiles, place buildings, then repopulate NPC + trigger.

## 2026-04-18 — Three-Zone Journey plan adopted

**Context:** Previous Phase 1–4 milestone retired. New narrative-driven plan finalized.

**Plan:** Three zones in one world scene — Home (spawn), Waterfront (clue), Sage's Grove (lever + cat sage + branching dialogue + endings). Six build phases: A (world layout), B (compass), C (north trigger), D (SE approach), E (lever mechanics), F (cat sage + endings).

**Tracking files updated:** CURRENT_GOAL.md, TASKS.md, ARCHITECTURE.md all reflect new phases.

**Asset audit complete:** All required assets present (grass/water tiles, compass UI, cat sprite, dialogue panel). No audio assets available — teleport will use white screen flash.

**Next:** Phase A — expand world_state.gd, rebuild world.tscn with three zones.

## 2026-04-19 — Phase A complete

**Completed:**
- `world_state.gd`: added `lever_activated`, `lever_pulled`, `sage_choice`, `objective_target`, `objective_active`, signals `objective_set`, `objective_nearby`, `zone_triggered`
- `world.gd`: zone constants defined (`WATERFRONT_POS`, `SAGE_GROVE_POS`), initial objective set to Waterfront on ready, `zone_triggered` signal connected with phase stubs
- `world.tscn`: World node now has world.gd attached, Dog repositioned to (0, 600), HomeZone added with Building1 + Building2 (Sprite2D region crops from tilemap_packed.png + collision), WaterfrontZone added with blue Polygon2D water area, SageGrove and SpawnPoint placed

**Approach note:** Water rendered as Polygon2D (code-driven) rather than painted tiles. Buildings as inline StaticBody2D nodes in scene.

**Next:** Programmatic zone generation — move zone/building definitions into world.gd code, strip static zone nodes from world.tscn, create reusable Building.tscn. Then Phase B (compass).

## 2026-04-19 — Programmatic zone generation

**Completed:**
- `Building.tscn` + `scripts/props/building.gd` created: reusable StaticBody2D, `@export region_rect` and `collision_size`, applies both in `_ready()`
- `world.gd` rewritten: zone data as typed constants (`ZONE_HOME`, `ZONE_WATERFRONT`, `ZONE_GROVE`), `_build_zones()` instantiates all content at runtime
- `world.tscn` stripped to skeleton: only Ground, Dog, Boundaries, SpawnPoint remain as static nodes

**Why:** Zones defined in code are easier to tweak, reposition, and eventually make data-driven. Eliminates growing scene hierarchy.

**Remaining in Phase A:** Asset/decorative pass — verify building region_rect crops, add props to each zone for visual identity. Needs planning before execution.

**Next:** Plan asset/decorative pass for Phase A, then Phase B (Compass).

