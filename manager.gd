extends Node2D

const COLLISION_CARD_MASK = 1

var card_being_dragged: CanvasItem
var screen_size: Vector2
var drag_offset: Vector2 = Vector2.ZERO
var is_hovering : bool


func _ready() -> void:
	screen_size = get_viewport_rect().size


func _process(delta: float) -> void:
	if card_being_dragged:
		var global_mouse_pos = get_global_mouse_position()
		
		card_being_dragged.global_position = Vector2(
			clamp(global_mouse_pos.x, 0, screen_size.x),
			clamp(global_mouse_pos.y, 0, screen_size.y)
		)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var card = raycast_check_for_card()
			if card:
				card_being_dragged = card
				var global_mouse_position = get_global_mouse_position()
				drag_offset = card_being_dragged.global_position - global_mouse_position
		else:
			card_being_dragged = null
			drag_offset = Vector2.ZERO

	
func start_drag(card):
	card_being_dragged = card
	var tween = create_tween()
	tween.tween_property(card, "scale", Vector2(1, 1), 0.15)
	
func finish_drag(card):
	var tween = create_tween()
	tween.tween_property(card_being_dragged, "scale", Vector2(1.05, 1.05), 0.15)
	card_being_dragged = null
	
			
func connect_card_signals(card):
	card.connect("hovered", on_hovered_over_card)
	card.connect("hover_exit", on_hovered_exit_card)
	
func on_hovered_over_card(card):
	if is_hovering:
		is_hovering = true
		highlight_card(card, true)
	
func on_hovered_exit_card(card):
	if !card_being_dragged:
		highlight_card(card, false)
		var new_card_hovered = raycast_check_for_card()
		if new_card_hovered:
			highlight_card(new_card_hovered, true)
		else:
			is_hovering = false
	
	
func highlight_card(card, hovered: bool):
		if hovered:
			var tween = create_tween()
			tween.tween_property(card, "scale", Vector2(1.05, 1.05), 0.05)
			
			card.z_index = 2 
		else:
			var tween = create_tween()
			tween.tween_property(card, "scale", Vector2(1, 1), 0.05)
			
			card.z_index = 1

func raycast_check_for_card():
	var space_state = get_viewport().world_2d.direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_viewport().get_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_CARD_MASK
	var result = space_state.intersect_point(parameters)
	if result.size() > 0:
		return result[0].collider.get_parent()
	return null
	
func get_card_highest_z_index(cards):
	var highest_z_card = cards[0].collider.get_parent()
	var highest_z_index = highest_z_card.z_index
	for  i in range(cards.size()):
		var current = cards[i].collider.get_parent()
		if  current.z_index > highest_z_index:
			highest_z_card = current
			highest_z_index = current.z_index
	return highest_z_card
