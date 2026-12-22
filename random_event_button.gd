extends TextureButton
const SPRITE_SIZE := 32
const SPRITE_CORDS :Dictionary = {"Enemy":[0,0],"Shop":[0,0],"Elite":[0,2]}
var button_type:String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var normal = AtlasTexture.new()
	var hover = AtlasTexture.new()
	normal.atlas = preload("res://sprites/buttons/Buttn_stone_001.png")
	hover.atlas = preload("res://sprites/buttons/Buttn_stone_001.png")
	var a = randi_range(0,100)
	if a <= 20: 
		button_type = "Shop"
	else: 
		button_type = "Enemy"
#	else:
#		button_type = "Elite"
	texture_normal = normal
	texture_hover = hover
	texture_normal.region = Rect2(SPRITE_CORDS[button_type][0]*SPRITE_SIZE,SPRITE_CORDS[button_type][1]*SPRITE_SIZE,SPRITE_SIZE,SPRITE_SIZE)
	texture_hover.region = Rect2(SPRITE_CORDS[button_type][0]*SPRITE_SIZE*2,SPRITE_CORDS[button_type][1]*SPRITE_SIZE,SPRITE_SIZE,SPRITE_SIZE)
