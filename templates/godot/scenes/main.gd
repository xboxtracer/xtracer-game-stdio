extends Node3D
## Boot scene for the project.
##
## Intentionally minimal: a flat ground plane, a sun and a camera so the project
## runs and can be inspected through the Godot MCP right away. Gameplay is added
## by the role agents — see docs/GDD.md and docs/ROADMAP.md.

func _ready() -> void:
	print("[boot] scene ready")
