extends Control
var map_row := preload("res://map_row.tscn")
var row_count := 5
var row_list :Array
var active_row
var active_row_pos_num :int
@onready var control := $MarginContainer/ScrollContainer/Control
@onready var vertical_cont := $MarginContainer/ScrollContainer/Control/VBoxContainer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	control.custom_minimum_size.y = row_count * 100
	for i in range(row_count):
		var spawning_row = map_row.instantiate()
		vertical_cont.add_child(spawning_row)
	row_list = get_tree().get_nodes_in_group("map_rows")
	active_row = row_list[-1]
	active_row_pos_num = -1
	active_row.enable_buttons(true)

func change_row():
	active_row.enable_buttons(false)
	active_row_pos_num -= 1
	active_row = row_list[active_row_pos_num]
	active_row.enable_buttons(true)
	
