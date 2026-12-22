extends Node


var enemy_turn :bool= false
var player_turn :bool= true
var paneled :bool= false
var real_order_num :int
var encounter_type_rand
var target_enemy :Node2D
var enemy_count
var slime_HP:int = 100
const BASE_SLIME_HP = 100
@onready var encounter = get_tree().get_first_node_in_group("encounter")
func iter_enemy(target_pos):
	if target_enemy != null:
		target_enemy.get_node("enemy_sprite").change_texture(target_enemy.enemy["Sprite"],target_enemy.enemy["Dimensions"],target_enemy.enemy["Scale"])
	print(target_pos)
	var enemies = get_tree().get_nodes_in_group("enemies")
	target_enemy = enemies[target_pos-1]
	target_enemy.get_node("enemy_sprite").selected_texture(target_enemy.enemy["Sprite"],target_enemy.enemy["Dimensions"],target_enemy.enemy["Scale"])
	print(target_enemy)
func enemy_dmg_effect(dmg,effect):
	target_enemy.HP -= dmg
func end_encounter():
	get_tree().get_first_node_in_group("random_map").change_row()
	get_tree().get_first_node_in_group("slime").end_turn()
