# Godot MCP Tool Reference

All tools are provided by the `godot` MCP server (configured in project `.claude.json`).

**Important:** The MCP spawns its own Godot subprocess — it does not connect to or control an already-open editor. If the editor is open and a file is changed via MCP, Godot will prompt "file changed on disk" but MCP has no awareness of that.

---

## Project tools

### list_projects
Find Godot projects in a directory.
- `directory` (required): path to search
- `recursive` (optional): search subdirectories (default: false)

### get_project_info
Get project metadata: name, Godot version, scene/script/asset counts.
- `projectPath` (required): absolute path to project root

### get_godot_version
Get the installed Godot version. No parameters.

### update_project_uids
Resave all resources to update UID references (Godot 4.4+).
- `projectPath` (required)

### get_uid
Get the UID for a specific file (Godot 4.4+).
- `projectPath` (required)
- `filePath` (required): path relative to project (e.g. `scenes/player/PlayerDog.tscn`)

---

## Editor and runtime tools

### launch_editor
Open the Godot editor for a project.
- `projectPath` (required)

### run_project
Run the game in debug mode.
- `projectPath` (required)
- `scene` (optional): specific scene to run (e.g. `scenes/world/World.tscn`)

### get_debug_output
Read stdout/stderr from the running game. Call after `run_project`.
No parameters.

### stop_project
Stop the running game. No parameters.

---

## Scene editing tools

### create_scene
Create a new `.tscn` file.
- `projectPath` (required)
- `scenePath` (required): destination path relative to project (e.g. `scenes/npc/NpcAnimal.tscn`)
- `rootNodeType` (optional): e.g. `Node2D`, `CharacterBody2D`

### add_node
Add a node to an existing scene.
- `projectPath` (required)
- `scenePath` (required): relative to project
- `nodeType` (required): e.g. `Sprite2D`, `CollisionShape2D`
- `nodeName` (required): name for the new node
- `parentNodePath` (optional): e.g. `"root"` or `"root/Player"` (defaults to root)
- `properties` (optional): object of property key/value pairs to set

### save_scene
Save (flush) changes to a scene file.
- `projectPath` (required)
- `scenePath` (required): relative to project
- `newPath` (optional): save to a new path (creates a variant)

### load_sprite
Assign a texture to a Sprite2D node.
- `projectPath` (required)
- `scenePath` (required): relative to project
- `nodePath` (required): e.g. `"root/Player/Sprite2D"`
- `texturePath` (required): relative to project (e.g. `assets/sprites/dog.png`)

### export_mesh_library
Export a scene as a MeshLibrary `.res` (3D — unlikely needed for this project).
- `projectPath` (required)
- `scenePath` (required)
- `outputPath` (required)
- `meshItemNames` (optional): array of item names to include
