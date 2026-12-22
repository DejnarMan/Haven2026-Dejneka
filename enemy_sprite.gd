extends TextureButton

func change_texture(texture,dimensions,added_scale):
	var normal = AtlasTexture.new()
	var hover = AtlasTexture.new()
	normal.atlas = texture
	hover.atlas = texture
	texture_normal = normal
	texture_hover = hover
	if texture != null:
		texture_normal.region = Rect2(0,0,dimensions,0)
		texture_hover.region = Rect2(dimensions*2,0,dimensions,0)
		scale = Vector2(added_scale,added_scale)
func selected_texture(texture,dimensions,added_scale):
	texture_normal.region = Rect2(dimensions,0,dimensions,0)
