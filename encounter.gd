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


func slime_movement():
	match state:
		"Jumping":
			$Pointer.visible = true
			var mouse_pos = %Slime.get_global_mouse_position()
			var mouse_vector = mouse_pos - starting_mouse_pos
			if Input.is_action_just_released("aim"): 
				mouse_vector = mouse_vector.normalized()
				var mouse_distance = starting_mouse_pos.distance_to(mouse_pos)
				if mouse_distance >= 20: mouse_distance = 20
				velocity.y = mouse_vector.y * mouse_distance * JUMP_VELOCITY
				velocity.x = mouse_vector.x * mouse_distance * JUMP_VELOCITY
				if encounter: state = "Encounter"
				else: state = "Movement" 
			$Pointer.rotation = (-mouse_vector).angle()
		"Encounter":
			$Pointer.visible = false
			var velocity_now := velocity
			%Slime.move_and_slide()
			if %Slime.get_slide_collision_count() > 0:
				var collider = %Slime.get_last_slide_collision()
				velocity = velocity_now.bounce(collider.get_normal())
			if not %Slime.is_on_floor() and velocity != Vector2.ZERO:
				$AnimationPlayer.stop()
				var angle = snapped(velocity.angle(), PI / 4)
				var index = wrapi(roundi(angle / (PI / 4)), 0, 8)
				var index_to_frame = {0:1,1:5,2:0,3:4,4:3,5:6,6:2,7:7,8:1}
				$Icon.frame = index_to_frame[index]
			else: $Icon.frame = 8
			if Input.is_action_just_pressed("aim") and mouse_pointing: 
				state = "Jumping"
				starting_mouse_pos = get_global_mouse_position()
				
				
				


func _on_mouse_pointing_mouse_entered():
	mouse_pointing = true


func _on_mouse_pointing_mouse_exited():
	mouse_pointing = false
