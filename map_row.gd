extends HBoxContainer
@onready var button1 := $TextureButton
@onready var button2 := $TextureButton2
@onready var button3 := $TextureButton3
@onready var button4 := $TextureButton4

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("map_rows")
	enable_buttons(false)
	


func enable_buttons(status):
	button1.disabled = not status
	button2.disabled = not status
	button3.disabled = not status
	button4.disabled = not status


func _button_1_pressed() -> void:
	print("but1 pressed")


func _button_2_pressed() -> void:
	print("but2 pressed")


func _button_3_pressed() -> void:
	print("but3 pressed")


func _button_4_pressed() -> void:
	print("but4 pressed")
