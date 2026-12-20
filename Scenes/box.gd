extends Area2D
class_name Box


signal delivered(box)

var pickup_zone: Area2D
var dropoff_zone: Area2D
var carried := false
var done := false

var fragile := false
var is_broken := false

signal broken(box)

func _on_body_entered(body: Node2D) -> void:
	if carried or not body.is_in_group("car"):
		return
	carried = true
	_attach_to.call_deferred(body)
	for icon in get_tree().get_nodes_in_group("Trunk"):
		icon.visible = true
	
	

func _attach_to(car: Node2D) -> void:
	if fragile:
		Manager.write_tip = true
		Manager.tip = "FRAGILE BOX!! DONT HIT ANYTHING"
	reparent(car.get_node("CargoPoint"))
	position = Vector2.ZERO

func _on_area_entered(area: Area2D) -> void:
	if carried:
		area.get_node("Pickup").hide()
		area.get_node("PickupIcon").hide()
	if done or area != dropoff_zone:
		return
	done = true
	delivered.emit(self)
	for icon in get_tree().get_nodes_in_group("Trunk"):
		icon.visible = false
	
func hit() -> void:
	if not fragile or is_broken:
		return
	is_broken = true
	broken.emit(self)
	for icon in get_tree().get_nodes_in_group("Trunk"):
		icon.visible = false
