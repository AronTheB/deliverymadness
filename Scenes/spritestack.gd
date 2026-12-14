extends Node2D

@export var sheet: Texture2D
@export var slices:= 10
@export var turn:= 0.0:
	set(value):
		turn = value
		queue_redraw()
@export_range(0.1, 1.0) var squash := 0.5:
	set(value):
		squash = value
		queue_redraw()
@export var spacing:= 1.3:
	set(value):
		spacing = value
		queue_redraw()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var car := get_parent() as Node2D
	queue_redraw()
	rotation = -car.rotation 
	turn = car.rotation
	
	
func _draw() -> void:
	var w:= float(sheet.get_width()/slices)
	var h:= float(sheet.get_height())
	var rect:= Rect2(-floorf(w / 2.0), -floorf(h / 2.0), w, h)
	var spin := Transform2D(turn, Vector2.ZERO)
	for z in slices:
		var lift := Transform2D(Vector2(1, 0), Vector2(0, squash), Vector2(0, -roundf(z * spacing)))
		draw_set_transform_matrix(lift * spin)
		draw_texture_rect_region(sheet, rect, Rect2(z * w, 0, w, h))
	draw_set_transform_matrix(Transform2D.IDENTITY)
