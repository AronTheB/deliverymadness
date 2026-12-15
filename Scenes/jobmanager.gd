extends Node2D
@export var box: PackedScene
@onready var zones_root: Node2D = $Zones
var zones: Array = []

func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func create_job() -> void:
	var picked = pick_two_zones()
	var pickup_zone = picked[0]
	var dropoff_zone = picked[1]
	
	zones = zones_root.get_children()
	var location: Marker2D = zones.pick_random()
	print(location)
	var spawned_box = box.instantiate()
	spawned_box.position = location.global_position
	add_child(spawned_box)

func pick_two_zones() -> Array:
	var pool = zones.duplicate()
	pool.shuffle()
	return [pool[0], pool[1]]
