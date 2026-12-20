extends Control

@onready var replay: Button = $Replay

func _process(delta: float) -> void:
	if Manager.score >= Manager.quota:
		replay.text = "CONTINUE TO NEXT DAY"
	else:
		replay.text = "START FROM THE BEGINING"

func _on_replay_pressed() -> void:
	if Manager.score < Manager.quota:
		Manager.failed = true
	get_tree().reload_current_scene()


func _on_back_to_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Lobby.tscn")
