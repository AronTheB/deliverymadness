extends Camera2D

@export var zoom_speed := 1
@export var min_zoom:= 0.1
@export var max_zoom: = 3.0
var dragging := false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			MOUSE_BUTTON_LEFT:
				dragging = event.pressed
	if event is InputEventMouseMotion and dragging:
		position -= event.relative
		print("dragging, pos: ", position)
				
