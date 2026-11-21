extends Node2D
var type
var shape = $Area2D/CollisionShape2D.shape
# Called when the node enters the scene tree for the first time.
func _ready():
	match type:
		"Basic attack":
			$Sprite2D.frame = 16
		"Basic heal":
			$Sprite2D.frame = 8
func _on_area_2d_body_entered(body):
	if body is CharacterBody2D:
		match type:
			"Basic attack":
				print("attacked")
			"Basic heal":
				print("heald")
