extends Node2D
var bubles := 	{"bubl":preload("res://sprites/buttons/bubl001.png"),"blue":preload("res://sprites/buttons/bubl_blu_ver001.png"),
				"green":preload("res://sprites/buttons/bubl_grn_ver001.png"),"red":preload("res://sprites/buttons/bubl_red_ver001.png")}
var type
# Called when the node enters the scene tree for the first time.
func _ready():
	match type:
		"Basic attack":
			$Sprite2D.texture = bubles["red"]
			$Sprite2D.hframes = 2
			$Sprite2D.vframes = 1
		"Basic heal":
			$Sprite2D.texture = bubles["green"]
			$Sprite2D.hframes = 2
			$Sprite2D.vframes = 1
	$AnimationPlayer.play("bubl")
func _on_area_2d_body_entered(body):
	if body is CharacterBody2D:
		match type:
			"Basic attack":
				Global.enemy_dmg_effect(10,0)
			"Basic heal":
				Global.slime_HP += 20
		body.restart()
