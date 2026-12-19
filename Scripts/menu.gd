extends CanvasLayer

func _on_deliver_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/SplitScreenGame.tscn")


func _on_just_drive_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/CasualDriving.tscn")
