extends Control
var paneled = false
var enabled = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	paneled = %Slime.paneled
	if (Input.is_action_just_pressed("open_random_map") and enabled and paneled) or Input.is_action_just_pressed("escape"):
		visible = false
		%Slime.paneled = false
		enabled = false
		%Slime.state = "Encounter"
		
	elif Input.is_action_just_pressed("open_random_map") and not paneled:
		enabled = true
		visible = true
		%Slime.paneled = true
		%Slime.state = "Paused"
