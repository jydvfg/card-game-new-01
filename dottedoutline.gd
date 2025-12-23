@tool
extends Node2D

@export var color: Color = Color.BLACK
@export var width: float = 5.0
@export var dash: float = 8.0

func _process(_delta):
	queue_redraw()

func _draw():
	var parent = get_parent()
	if parent is Polygon2D:
		var poly = parent.polygon # This gets the points of your card
		if poly.size() > 1:
			for i in range(poly.size()):
				var p1 = poly[i]
				# This handles connecting the last point back to the first
				var p2 = poly[(i + 1) % poly.size()] 
				draw_dashed_line(p1, p2, color, width, dash)
