extends Node2D
@export var box: PackedScene
@onready var zones_root: Node2D = $Zones
var zones: Array = []

func _ready() -> void:
	zones = zones_root.get_children()
	create_job()

func _process(delta: float) -> void:
	pass
	
func create_job() -> void:
	var picked = pick_two_zones()
	var pickup_zone = picked[0]
	var dropoff_zone = picked[1]
	print("pickup zone: " ,pickup_zone.name)
	print("dropoff zone: " ,dropoff_zone.name)
	zones = zones_root.get_children()
	var location: Area2D = pickup_zone
	var spawned_box = box.instantiate()
	add_child(spawned_box)
	spawned_box.global_position = pickup_zone.global_position
	spawned_box.dropoff_zone = dropoff_zone
	spawned_box.delivered.connect(_on_box_delivered)
	
func _on_box_delivered(delivered_box) -> void:
	print("new j*b")
	delivered_box.queue_free()
	create_job.call_deferred()
	
func pick_two_zones() -> Array:
	var pool = zones.duplicate()
	pool.shuffle()
	return [pool[0], pool[1]]
