extends CanvasLayer

@onready var left_color: ColorRect = $HBoxContainer/LeftColor
@onready var right_color: ColorRect = $HBoxContainer/RightColor
@onready var left_text: Label = $LeftText
@onready var right_text: Label = $RightText
@onready var middle_text: Label = $MiddleText
@onready var skip_text: Label = $SkipText
@onready var timer: Timer = $Timer2
@export var game_timer: Timer
@onready var buttons: Control = $Buttons
var current_part = 0
var count := 3

func _ready() -> void:
	left_color.modulate.a = 0
	right_color.modulate.a = 0
	left_text.text = ""
	right_text.text = ""
	middle_text.text = ""
	skip_text.text = "Press SPACE to skip"
	update_tutorial()
	for ui in get_tree().get_nodes_in_group("ui"):
		ui.visible = false
	if Manager.tutorial_played:
			current_part = 5
			update_tutorial()
	Manager.game_over = false
	



var texts = [
	"Welcome to DELIVERY MADNESS",
	
	"On the left side of the screen you can see the CAR 
	\n Try controlling it with WASD",
	
	"On the right side theres a MAP \n
	Hold down left click and drag it to move \n
	and use the scroll to zoom in or out",
	
	"Your main objective is to find Boxes and deliver them\n
	(NPC icon is PICKUP, BOX icon is DROPOFF)",
	
	"The game CAN be played solo but it is \n
	BETTER TOGEATHER\n
	(1 player controls the car the 2nd the map)"
]

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if current_part == 5:
			return
		
		if event.keycode == KEY_SPACE:
			current_part += 1
			left_text.text = ""
			right_text.text = ""
			middle_text.text = ""
			right_color.modulate.a = 0.0
			left_color.modulate.a = 0.0
			update_tutorial()
			print(current_part)
				
func update_tutorial() -> void:
	if current_part == 0:
		middle_text.text = texts[current_part]
		right_color.modulate.a = 0.7
		left_color.modulate.a = 0.7
	elif current_part == 1:
		left_text.text = texts[current_part]
		right_color.modulate.a = 0.7
	elif current_part == 2:
		right_text.text = texts[current_part]
		left_color.modulate.a = 0.7
	elif current_part == 3:
		middle_text.text = texts[current_part]
		right_color.modulate.a = 0.7
		left_color.modulate.a = 0.7
	elif current_part == 4:
		middle_text.text = texts[current_part]
		right_color.modulate.a = 0.7
		left_color.modulate.a = 0.7
		
	elif current_part == 5:
		left_color.modulate.a = 0
		right_color.modulate.a = 0
		skip_text.visible = false
		timer.start()
		middle_text.text = "3"
		middle_text.pivot_offset = middle_text.size / 2
		middle_text.scale = Vector2(2, 2)
		Manager.tutorial_played = true


func _on_timer_2_timeout() -> void:
	count -= 1
	if count > 0:
		middle_text.text = str(count)
	elif count == 0:
		for ui in get_tree().get_nodes_in_group("ui"):
			ui.visible = true
		middle_text.text = "GO!"
		timer.wait_time = 0.6
		var spawner: Node2D = get_tree().get_first_node_in_group("spawner")
		spawner.visible = true
	else:
		game_timer.start()
		timer.stop()
		middle_text.hide()
		

func _on_timer_over() -> void:
	if Manager.score > Manager.quota:
		middle_text.text = "Day %d complete\n Quota:%d Score: %d" % [Manager.current_day, Manager.quota, Manager.score]
	elif Manager.score < Manager.quota:
		middle_text.text = "Day %d failed\n Quota:%d Score: %d" % [Manager.current_day, Manager.quota, Manager.score]
		Manager.failed = true
	middle_text.label_settings.paragraph_spacing = 0
	middle_text.show()
	middle_text.scale = Vector2.ONE
	Manager.game_over = true
	for ui in get_tree().get_nodes_in_group("ui"):
			ui.visible = false
	buttons.visible = true
	
func _process(delta: float) -> void:
	if Manager.write_tip:
		Manager.write_tip = false
		middle_text.text = Manager.tip
		middle_text.scale = Vector2.ONE
		middle_text.show()
		await get_tree().create_timer(1.5).timeout
		if not Manager.game_over:
			middle_text.hide()
	
	
