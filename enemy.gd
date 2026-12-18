extends "res://enemies.gd"
var HP = 30
var order_number = -1
var DMG = 10
func _ready():
	add_to_group("enemies")
	for i in get_tree().get_nodes_in_group("enemies"):
		order_number += 1
	
func _process(_delta):
	if Global.enemy_turn:
		Global.slime_HP -= DMG
		Global.enemy_turn = false
		Global.player_turn = true 

	print(HP,order_number)
func _on_enemy_sprite_pressed():
	Global.iter_enemy(order_number)
