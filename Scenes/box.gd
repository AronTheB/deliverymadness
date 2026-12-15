extends Area2D


func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("car"):
		print("CAAAARRRR")
	pass # Replace with function body.
