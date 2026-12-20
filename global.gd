extends Node


var enemy_turn :bool= false
var player_turn :bool= true
var paneled :bool= false
var encounter_type_rand
var target_enemy
var enemy_count
var slime_HP:int = 100
const BASE_SLIME_HP = 100
@onready var encounter = get_tree().get_first_node_in_group("encounter")
func iter_enemy(target_pos):
	print(target_pos)
	var enemies = get_tree().get_nodes_in_group("enemies")
	target_enemy = enemies[target_pos-1]
	print(target_enemy)
func enemy_dmg_effect(dmg,effect):
	target_enemy.HP -= dmg
func end_encounter():
	get_tree().get_first_node_in_group("random_map").change_row()
	get_tree().get_first_node_in_group("slime").end_turn()
