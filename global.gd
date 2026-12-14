extends Node


var enemy_turn :bool= false
var player_turn :bool= true
var paneled :bool= false
var target_enemy
var slime_HP:int = 100
@onready var encounter = get_tree().get_first_node_in_group("encounter")
func iter_enemy(target_pos):
	var enemies = get_tree().get_nodes_in_group("enemies")
	target_enemy = enemies[target_pos]
func deal_dmg_effect(dmg,effect):
	target_enemy.HP -= dmg
