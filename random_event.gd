extends Button
var icons: Array[Texture2D] = [
	preload("res://icon.png"),
	preload("res://icon.png"),
	preload("res://icon.png")
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var a = randi_range(0,100)
	if a <= 20: 
		icon = icons[0]
	elif a <= 50: 
		icon = icons[1]
	else:
		icon = icons[2]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
