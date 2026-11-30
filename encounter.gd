extends Node2D
var encounter_type = "GM"
var state :String= "Encounter"
var velocity :Vector2= Vector2.ZERO
const SPEED = 300.0
const JUMP_VELOCITY = -10.0
const SMALL_JUMP_VELOCITY = -400
var mouse_pos: Vector2= Vector2.ZERO
var starting_mouse_pos: Vector2 = Vector2.ZERO
var mouse_vector: Vector2 = Vector2.ZERO
var mouse_distance: float= 0
var encounter :bool = true
var HP :int = 100
var TP_pos :Vector2 = Vector2.ZERO
var DMG = 10
var mouse_pointing = false
var zooming = true
# Called when the node enters the scene tree for the first time.
func _ready():
	match encounter_type:
		"GM":
			pass
		"3 Skeletons": 
			pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	global_position = %Slime.global_position
	global_position.x += 140
