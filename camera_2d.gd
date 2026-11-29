extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if %Slime.zooming and Input.is_action_just_pressed("zommin"):
		zoom *= 1.1
	elif %Slime.zooming and Input.is_action_just_pressed("zoomout"):
		zoom *= 0.9
