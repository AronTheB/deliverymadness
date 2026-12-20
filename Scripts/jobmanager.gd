extends Node2D
@export var box: PackedScene
@onready var zones_root: Node2D = $Zones
var zones: Array = []
@export var label: Label
var current_pickup: Area2D
var current_dropoff: Area2D
var job_reward := 0

var int_score := 0
@export var base_score:= 5

func _ready() -> void:
	zones = zones_root.get_children()
	label.text = "Score: %d" % int_score 
	create_job()
	self.show()
	

func _process(delta: float) -> void:
	if Manager.game_over:
		self.hide()
	
func create_job() -> void:
	var picked = pick_two_zones()
	var pickup_zone = picked[0]
	var dropoff_zone = picked[1]
	current_pickup = pickup_zone
	current_dropoff = dropoff_zone
	pickup_zone.get_node("Pickup").show()
	pickup_zone.get_node("PickupIcon").show()
	pickup_zone.get_node("PickupIcon").modulate = Color("#ffff38")
	dropoff_zone.get_node("Dropoff").show()
	dropoff_zone.get_node("DropoffIcon").show()

	print("pickup zone: " ,pickup_zone.name)
	print("dropoff zone: " ,dropoff_zone.name)
	zones = zones_root.get_children()
	var location: Area2D = pickup_zone
	var spawned_box = box.instantiate()
	add_child(spawned_box)
	spawned_box.global_position = pickup_zone.global_position
	spawned_box.dropoff_zone = dropoff_zone
	spawned_box.delivered.connect(_on_box_delivered)
	
	var distance = pickup_zone.global_position.distance_to(dropoff_zone.global_position)
	job_reward = int(distance / 10) + base_score
	
func _on_box_delivered(delivered_box) -> void:
	Manager.score += job_reward
	label.text = "Score: %d" % Manager.score 
	print("new j*b")
	delivered_box.queue_free()
	current_dropoff.get_node("Dropoff").hide()
	current_dropoff.get_node("DropoffIcon").hide()
	create_job.call_deferred()

func pick_two_zones() -> Array:
	var pool = zones.duplicate()
	pool.shuffle()
	var pickup = null
	for zone in pool:
		if zone != current_dropoff:
			pickup = zone
			break
	pool.erase(pickup)
	var dropoff = pool[0]
	return [pickup, dropoff]
