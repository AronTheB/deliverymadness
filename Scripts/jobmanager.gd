extends Node2D
@export var box: PackedScene
@onready var zones_root: Node2D = $Zones
var zones: Array = []
@export var label: Label
var current_pickup: Area2D
var current_dropoff: Area2D
var job_reward := 0
var multiplier := 1
var fragile_spawn_chance := 15

var int_score := 0
@export var base_score:= 5

func _ready() -> void:
	zones = zones_root.get_children()
	if Manager.failed:
		Manager.score = 0
		Manager.quota = 0
		Manager.current_day = 0
		Manager.failed = false
	fragile_spawn_chance += 10
	create_job()
	self.show()
	Manager.current_day += 1
	Manager.quota += 75
	Manager.score = 0
	label.text = str(Manager.quota, "/", Manager.score)
	print(Manager.current_day," ", Manager.quota)

func _process(delta: float) -> void:
	if Manager.game_over:
		self.hide()
	
func create_job() -> void:
	multiplier = 1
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
	var spawned_box = box.instantiate()
	spawned_box.fragile = randf() < fragile_spawn_chance / 100.0
	spawned_box.broken.connect(_on_box_broken)
	
	if spawned_box.fragile:
		pickup_zone.get_node("PickupIcon").modulate = Color("b11e00ff")
		multiplier = 2
		
		
	add_child(spawned_box)
	spawned_box.global_position = pickup_zone.global_position
	spawned_box.dropoff_zone = dropoff_zone
	spawned_box.delivered.connect(_on_box_delivered)
	
	var distance = pickup_zone.global_position.distance_to(dropoff_zone.global_position)
	job_reward = (int(distance / 10) + base_score) * multiplier
	
func _on_box_delivered(delivered_box) -> void:
	Manager.score += job_reward
	label.text = str(Manager.quota, "/", Manager.score)
	print("new j*b")
	delivered_box.queue_free()
	current_dropoff.get_node("Dropoff").hide()
	current_dropoff.get_node("DropoffIcon").hide()
	create_job.call_deferred()
	
func _on_box_broken(broken_box) -> void:
	broken_box.queue_free()
	current_dropoff.get_node("Dropoff").hide()
	current_dropoff.get_node("DropoffIcon").hide()
	create_job.call_deferred()
	Manager.write_tip = true
	Manager.tip = "Delivery Failed"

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
