extends Node2D
func _ready():
	add_to_group("encounter")
func _on_turn_button_pressed():
	%Slime.end_turn()
func _process(delta):
	$Label.text = "jumps: %d / %d"  % [%Slime.jump_count,%Slime.BASE_JUMP_COUNT]
	$Label2.text = "HP: %d / %d"  % [Global.slime_HP,Global.BASE_SLIME_HP]
