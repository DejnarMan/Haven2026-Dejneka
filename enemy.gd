extends "res://enemies.gd"
var HP
var max_HP
var order_number = 0
var DMG
var encounter_type
var enemy
var enemy_count
var real_order_num = 0
func _ready():
	add_to_group("enemies")
	for i in get_tree().get_nodes_in_group("enemies"):
		order_number += 1
func new_enc(type):
	encounter_type = ENCOUNTERS[Global.encounter_type_rand]
	enemy_count = len(encounter_type)
	print(enemy_count)
	Global.enemy_count = enemy_count
	match enemy_count:
		1:
			if order_number == 3:
				enemy = ENEMY_TYPES[encounter_type[real_order_num-1][0]]
			else:
				enemy = null
		2:
			if order_number == 2 or order_number == 4:
				enemy = ENEMY_TYPES[encounter_type[real_order_num-1][0]]
			else: 
				enemy = null
		3:
			if order_number == 1 or order_number == 3 or order_number == 5:
				Global.real_order_num += 1
				real_order_num = Global.real_order_num
				enemy = ENEMY_TYPES[encounter_type[real_order_num-1][0]]
			else: 
				enemy = null
		4:
			if order_number == 1 or order_number == 2 or order_number == 4 or order_number == 5:
				enemy = ENEMY_TYPES[encounter_type[real_order_num-1][0]]
			else: 
				enemy = null
		5:
			enemy = ENEMY_TYPES[encounter_type[real_order_num-1][0]]
	print(enemy)
	if enemy != null:
		$enemy_sprite.change_texture(enemy["Sprite"],enemy["Dimensions"],enemy["Scale"])
		$enemy_sprite.disabled = false
		HP = enemy["HP"]
		max_HP = enemy["HP"]
		DMG = enemy["DMG"]
		visible = true
		
	elif enemy == null:
		$enemy_sprite.disabled = true
		visible = false
func die():
	Global.target_enemy = null
	$enemy_sprite.change_texture(null,null,null)
	$enemy_sprite.disabled = true
	enemy = null
	Global.enemy_count -= 1
	visible = false
func _process(_delta):
	if Global.enemy_count == 0:
		Global.end_encounter()
		Global.enemy_count = null
	if enemy != null: 
		$Label.text = "%d / %d" % [HP,max_HP]
		if HP <= 0: die()
func _on_enemy_sprite_pressed():
	Global.iter_enemy(order_number)
func player_dmg_effects():
	Global.slime_HP -= enemy["DMG"]
func escape(value):
	$enemy_sprite.disabled = value
