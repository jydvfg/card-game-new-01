@tool
extends Control

# These show up in your inspector so you can tweak them easily
@export var color: Color = Color.CYAN
@export var thickness: float = 2.0
@export var dash_gap: float = 10.0 # Length of the dash + gap

func _process(_delta):
	queue_redraw() # Forces the editor to show changes instantly

func _draw():
	var r = Rect2(Vector2.ZERO, size)
	
	# We are drawing 4 dashed lines manually. 
	# This is the ONLY way to guarantee it looks right in all Godot versions.
	draw_dashed_line(Vector2(0,0), Vector2(size.x, 0), color, thickness, dash_gap) # Top
	draw_dashed_line(Vector2(size.x, 0), size, color, thickness, dash_gap)         # Right
	draw_dashed_line(size, Vector2(0, size.y), color, thickness, dash_gap)         # Bottom
	draw_dashed_line(Vector2(0, size.y), Vector2(0,0), color, thickness, dash_gap) # Left
