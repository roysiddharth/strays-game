# CLAUDE.md

## Project
Strays

A small narrative exploration game in Godot 4.x where the player controls a dog in a neighborhood. The immediate goal is not to build the full dream game. The immediate goal is to build a small, complete, playable vertical slice as fast as possible.

## Core working principles

This project is optimized for:
- fast iteration
- code-first workflow
- reusable systems
- visible progress every session
- small scoped tasks
- finishing playable slices before expanding scope

This project is explicitly not optimized for:
- premature architecture
- overbuilding systems
- large refactors without clear payoff
- speculative features
- solving the full game too early

When in doubt, choose the smallest implementation that makes the game more playable today.

## Current development philosophy

We are building this in layers:

1. Make it playable
2. Make it readable and reusable
3. Make it pleasant
4. Expand only after the small slice is complete

A rough playable game is better than an impressive unfinished system.

## Engine and tech constraints

- Engine: Godot 4.x
- Language: GDScript only
- Initial scope: 2D top-down
- Focus: small vertical slice
- No additional languages unless explicitly requested
- No plugins unless explicitly requested
- No unnecessary dependencies
- No premature runtime AI features
- No custom engine work

## Code-first workflow

This is a code-oriented Godot project.

Godot should be treated primarily as:
- runtime
- scene viewer
- debugger
- inspector
- collision and layout helper
- animation preview tool

Most logic should live in code and data files, not in editor-only setup.

Prefer:
- reusable scenes
- small scripts
- exported variables
- signals
- data-driven content
- clean folder structure

Avoid:
- giant monolithic scenes
- duplicated node setups
- hardcoded one-off logic spread across many scenes
- hand-building many copies of the same object when one reusable scene will do

## Reusability rules

Always prefer reusable building blocks over one-off implementations.

Examples:
- use one `Building.tscn` scene instead of many unique building nodes
- use one `Npc.tscn` base scene instead of custom wiring each time
- use one generic `StoryTrigger.tscn` scene instead of many custom trigger scripts
- use one reusable `DialogueBox.tscn` for all dialogue UI

Before creating a new script or scene, check:
1. Can an existing one be extended?
2. Can this be parameterized with `@export` values?
3. Can this become a generic system instead of a one-off hack?

Do not overabstract too early. Reuse should reduce complexity, not increase it.

## Task execution rules

Work only on the currently active goal.

Do not introduce extra features unless explicitly requested.

Do not silently expand scope.

For every task:
- keep the implementation small
- make the result visible in-game if possible
- explain which files were changed
- keep code readable
- avoid unnecessary cleverness

When implementing, prefer:
- one small completed feature
over
- three half-finished systems

## Required project tracking files

If these files do not exist, create them in the project root before making feature changes:

- `README.md`
- `CURRENT_GOAL.md`
- `TASKS.md`
- `ARCHITECTURE.md`
- `DEVLOG.md`

These files are part of the workflow and must stay updated.

### README.md
Purpose:
- short project overview
- setup and run instructions
- current state of the project
- folder structure summary

Keep it short and practical.

### CURRENT_GOAL.md
Purpose:
- one active milestone only
- exact current definition of done
- what we are building right now
- what is explicitly out of scope right now

This is the most important planning file.
There should only be one active goal at a time.

### TASKS.md
Purpose:
- checklist of concrete implementation tasks
- ordered from highest priority to lowest
- tasks should be small enough to complete in one focused session where possible

Use markdown checkboxes.
Break large goals into small visible tasks.

### ARCHITECTURE.md
Purpose:
- short explanation of project structure
- major scenes
- major systems
- naming conventions
- how systems relate to each other

Keep this lightweight.
This is not a giant design doc.

### DEVLOG.md
Purpose:
- append-only progress log
- what was completed
- what changed
- what blockers came up
- what should happen next

Every meaningful work session should add a short entry.

## File update workflow

Before coding:
1. Read `CURRENT_GOAL.md`
2. Read `TASKS.md`
3. Identify the next smallest useful task
4. Confirm the task matches the current goal

While coding:
1. change only what is needed
2. keep files small and focused
3. reuse existing scenes and systems where possible

After coding:
1. update `TASKS.md`
2. update `DEVLOG.md`
3. update `ARCHITECTURE.md` if structure changed
4. summarize changed files and what remains

## How work should feel

The workflow should feel:
- calm
- incremental
- concrete
- visible
- grounded in the current milestone

It should not feel:
- sprawling
- speculative
- overloaded
- overdesigned
- like we are building the whole game at once

The standard loop is:

1. choose one small task
2. implement it
3. run the game
4. fix obvious issues
5. update tracking files
6. move to the next task

## Scope control

This project must aggressively control scope.

If a proposed task introduces any of the following too early, push back and keep it simple:
- procedural world systems beyond the current milestone
- runtime AI narrative generation
- complex inventories
- combat systems
- large save systems
- day/night simulation beyond what is needed
- advanced NPC scheduling
- content pipelines
- custom editors
- premature optimization

Always ask:
Does this help us finish the current vertical slice?

If not, defer it.

## Current implementation style

Prefer:
- GDScript
- scenes as reusable prefabs
- exported variables for tuning
- signal-based communication
- simple composition over inheritance-heavy structures
- straightforward naming
- comments only where they help clarity

Avoid:
- deep inheritance trees
- hidden magic
- tightly coupled scene references
- giant manager classes unless truly necessary
- unnecessary abstraction
- writing systems for hypothetical future features

## Naming conventions

Use clear and direct names.

Scenes:
- `PlayerDog.tscn`
- `NpcAnimal.tscn`
- `DialogueBox.tscn`
- `StoryTrigger.tscn`
- `Building.tscn`

Scripts:
- `player_dog.gd`
- `npc_animal.gd`
- `dialogue_box.gd`
- `story_trigger.gd`
- `world_state.gd`

Avoid vague names like:
- `manager2.gd`
- `stuff.gd`
- `temp_script.gd`

## Folder structure guidance

Use a clean structure similar to this:

```text
res://
  scenes/
    player/
    npc/
    world/
    ui/
    triggers/
    props/
  scripts/
    player/
    npc/
    world/
    ui/
    systems/
  assets/
    sprites/
    tiles/
    audio/
    fonts/
  data/
  docs/
```

Adjust only if there is a strong reason.

## When asked to plan work

When asked to plan or propose next steps:

* start from the current goal
* propose the smallest useful sequence
* prefer 3 to 7 concrete tasks
* each task should produce a visible outcome if possible

Do not propose a giant roadmap unless explicitly requested.

## When asked to code

When asked to implement something:

* first inspect the relevant files
* preserve existing structure where reasonable
* implement the smallest version that works
* keep it reusable
* avoid adding unrelated systems
* explain all changed files
* note any assumptions clearly

## When creating a new system

Every new system should answer:

* what problem it solves now
* how it is reused
* how it stays simple
* how it avoids locking us into a bad architecture

If those answers are weak, do not build the system yet.

## Debugging approach

When debugging:

1. identify the exact symptom
2. inspect the narrowest relevant files
3. fix the simplest likely cause first
4. avoid broad rewrites unless necessary
5. explain the cause and fix clearly

## Definition of success

Success right now is not:

* building the full dream game
* having perfect architecture
* making the editor look impressive

Success right now is:

* a small playable game
* clear next tasks
* a codebase that is easy to extend
* momentum

## Required initialization behavior

If the tracking files are missing, create them first with sensible starter content based on the current project.

On first run in a fresh workspace:

1. inspect the existing project structure
2. create any missing tracking files
3. populate them with practical initial content
4. identify the current playable milestone
5. propose the next 3 to 5 concrete implementation tasks
6. wait for the next coding instruction unless explicitly asked to start implementing immediately

## Skills

Always use `/godot-world-building-systems` when working on world layout, TileMap/TileMapLayer setup, reusable scenes, interaction triggers, or WorldState.

Always use `/godot-mcp` when running the game, reading debug output, inspecting or modifying scenes/scripts, or verifying fixes via the Godot MCP server.

Use the `context7` mcp to fetch information about the Godot Docs, when required.

## Behavioral instruction

Be practical.
Be conservative with scope.
Prefer finishing over expanding.
Prefer reusable scenes and scripts over one-off hacks.
Prefer visible progress over theoretical improvements.
Keep the project moving.
