extends Camera2D

@export var zoom_speed := 1.1
@export var min_zoom:= 0.1
@export var max_zoom: = 3.0
var dragging := false
@export var icon_base := 1.0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			MOUSE_BUTTON_LEFT:
				dragging = event.pressed
			MOUSE_BUTTON_WHEEL_UP:
				zoom_at_cursor(zoom_speed)
			MOUSE_BUTTON_WHEEL_DOWN:
				zoom_at_cursor(1.0 / zoom_speed )
				
	if event is InputEventMouseMotion and dragging:
		position -= event.relative
				

func zoom_at_cursor(factor: float) -> void:
	var before := get_global_mouse_position()
	var z := clampf(zoom.x * factor, min_zoom, max_zoom)
	zoom = Vector2(z, z)
	position += before - get_global_mouse_position()
	
func _process(delta: float) -> void:
	var scal := icon_base / zoom.x
	for icon in get_tree().get_nodes_in_group("icon"):
		icon.scale = Vector2(scal, scal)
