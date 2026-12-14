extends Node2D
func _ready():
	add_to_group("encounter")
func _on_turn_button_pressed():
	%Slime.end_turn()
