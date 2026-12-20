extends Line2D

var point

func _ready() -> void:
	top_level = true

func _physics_process(delta: float) -> void:
	point = get_parent().global_position
	add_point(point)
	if points.size() > 20:
		remove_point(0)
