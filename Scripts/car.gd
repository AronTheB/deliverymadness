extends CharacterBody2D

@export var wheel_base = 70
@export var steering_angle = 15
@export var engine_power = 900
@export var friction = 55
@export var drag = 0.06
@export var reverse_power = -450
@export var reverse_speed = 250
@export var slip_speed = 400
@export var traction_fast = 2.5
@export var traction_slow = 10
@onready var stack: Node2D=  $Stack
@export var idle_turn = 5.0
@onready var engine_sound: AudioStreamPlayer = $EngineSound
@onready var particle: CPUParticles2D = $CPUParticles2D
@onready var cargo_point = $CargoPoint

var acceleration = Vector2.ZERO
var steer_direction

func _ready() -> void:
	engine_sound.play()

func _physics_process(delta):
	acceleration = Vector2.ZERO
	steer_direction = Input.get_axis("left", "right") * deg_to_rad(steering_angle)
	if Input.is_action_pressed("forward"):
		acceleration = transform.x * engine_power
	if Input.is_action_pressed("back"):
		acceleration = transform.x * reverse_power
	var speed_ratio := clampf(velocity.length() / 600.0, 0.0, 1.0)
	engine_sound.pitch_scale = lerpf(0.6, 1.8, speed_ratio)
	engine_sound.volume_db = lerpf(-30, -16, speed_ratio)
	var gradient: Gradient = particle.color_ramp
	var c: Color = gradient.get_color(0)
	gradient.set_color(0, Color(c, lerpf(0.2, 1.0, speed_ratio)))
	apply_friction(delta)
	calculate_steering(delta)
	var idle = not Input.is_action_pressed("ui_up") and not Input.is_action_pressed("ui_down")
	if idle and steer_direction != 0 and velocity.length() < 35:
		rotation += steer_direction * idle_turn * delta
	velocity += acceleration * delta
	var speed_before = velocity.length()
	move_and_slide()
	
	if speed_before > 50 and get_slide_collision_count() > 0:
		for i in get_slide_collision_count():
			if get_slide_collision(i).get_collider().is_in_group("building"):
				for box in cargo_point.get_children():
					box.hit()

func apply_friction(delta):
	if acceleration == Vector2.ZERO and velocity.length() < 5:
		velocity = Vector2.ZERO
	var friction_force = velocity * friction * delta
	var drag_force = velocity * velocity.length() * drag * delta
	acceleration -= drag_force + friction_force

func calculate_steering(delta):
	var rear_wheel = position - transform.x * wheel_base / 2.0
	var front_wheel = position + transform.x * wheel_base / 2.0
	rear_wheel += velocity * delta
	front_wheel += velocity.rotated(steer_direction) * delta
	var new_heading = rear_wheel.direction_to(front_wheel)
	var traction = traction_slow
	if velocity.length() > slip_speed:
		traction = traction_fast
	var d = new_heading.dot(velocity.normalized())
	if d > 0:
		velocity = lerp(velocity, new_heading * velocity.length(), traction * delta)
	elif d < 0:
		velocity = -new_heading * min(velocity.length(), reverse_speed)
	rotation = new_heading.angle()
