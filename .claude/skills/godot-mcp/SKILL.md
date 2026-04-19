---
name: godot-mcp
description: Instruction manual for using the Godot MCP tools in this project. Use when running the game, reading debug output, inspecting or modifying scenes/scripts, or verifying fixes via the Godot MCP server. Covers tools: launch_editor, run_project, stop_project, get_debug_output, get_project_info, list_projects, get_godot_version, create_scene, add_node, save_scene, load_sprite, get_uid, update_project_uids.
---

# Godot MCP — Workflow Guide

Use these tools when working on the Strays Godot 4.x project. All tools call into the Godot MCP server.

**Note:** The MCP spawns its own Godot subprocess. It does not connect to an already-open editor. Scripts and scenes are edited directly via the filesystem (Read/Edit/Write tools) — the MCP handles running, scene structure, and node wiring.

## Standard debug loop

1. `run_project` — launch the game
2. `get_debug_output` — read stdout/stderr for errors and print statements
3. Read/Edit the relevant `.gd` or `.tscn` file directly
4. Repeat from step 1 to verify

## Tool decision guide

| Goal | Tool |
|---|---|
| Inspect project metadata and file counts | `get_project_info` |
| Find projects in a directory | `list_projects` |
| Open the editor | `launch_editor` |
| Run the game | `run_project` |
| Read crash or print output | `get_debug_output` |
| Stop the running game | `stop_project` |
| Create a new `.tscn` scene | `create_scene` |
| Add a node to a scene | `add_node` |
| Save scene changes to disk | `save_scene` |
| Assign a texture to a Sprite2D | `load_sprite` |
| Get a file's UID (Godot 4.4+) | `get_uid` |
| Resave all resources to fix UIDs | `update_project_uids` |

## Key rules

- Scripts (`.gd`) are plain text — read and edit them directly with Read/Edit/Write tools, not via MCP.
- Use `add_node` + `save_scene` to modify scene structure; use Read/Edit for script logic.
- Always call `get_debug_output` after `run_project` to catch errors before proceeding.
- If the editor is open, file changes from outside will trigger a "reload" prompt in the editor — this is expected.

## Full tool reference

See `./godot-mcp-tool-reference.md` for parameter details on all tools.
