extends TextureButton
const SPRITE_SIZE := 32
const SPRITE_CORDS :Dictionary = {"Enemy":[0,0],"Shop":[1,0],"Elite":[2,0]}
var button_type:String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var sprite = AtlasTexture.new()
	sprite.atlas = preload("res://sprites/SLime_all001.png")
	var a = randi_range(0,100)
	if a <= 20: 
		button_type = "Shop"
	elif a <= 50: 
		button_type = "Enemy"
	else:
		button_type = "Elite"
	texture_normal = sprite
	texture_normal.region = Rect2(SPRITE_CORDS[button_type][0]*SPRITE_SIZE,SPRITE_CORDS[button_type][1]*SPRITE_SIZE,SPRITE_SIZE,SPRITE_SIZE)
