extends Label
@onready var timer: Timer = $Timer

signal over

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var seconds_left := ceili(timer.time_left)
	self.text = "%d:%02d" % [seconds_left / 60, seconds_left % 60]
	


func _on_timer_timeout() -> void:
	self.text = "0:00"
	
	over.emit()
