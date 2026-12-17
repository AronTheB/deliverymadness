extends Node

@onready var left_vp: SubViewport = $HBoxContainer/LeftContainer/LeftViewport
@export var right_vp: SubViewport

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	right_vp.world_2d = left_vp.world_2d


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
