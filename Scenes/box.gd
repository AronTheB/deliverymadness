extends Area2D
class_name Box


signal delivered(box)

var dropoff_zone: Area2D
var carried := false
var done := false

func _on_body_entered(body: Node2D) -> void:
	if carried or not body.is_in_group("car"):
		return
	carried = true

func _on_area_entered(area: Area2D) -> void:
	if done or area != dropoff_zone:
		return
	done = true
	delivered.emit(self)
