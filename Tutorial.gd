extends CanvasLayer

@onready var left_color: ColorRect = $HBoxContainer/LeftColor
@onready var right_color: ColorRect = $HBoxContainer/RightColor
@onready var left_text: Label = $LeftText
@onready var right_text: Label = $RightText
@onready var middle_text: Label = $MiddleText
@onready var skip_text: Label = $SkipText
var current_part = 0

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
		for ui in get_tree().get_nodes_in_group("ui"):
			ui.visible = true
	elif current_part == 5:
		left_color.modulate.a = 0
		right_color.modulate.a = 0
		skip_text.visible = false
	else:
		skip_text.visible = false
