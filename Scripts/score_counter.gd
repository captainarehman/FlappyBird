extends HBoxContainer

@export var digit_textures : Array[Texture2D]  

func set_score(value: int):
	for child in get_children():
		child.queue_free()
	for ch in str(value):
		var rect = TextureRect.new()
		rect.texture = digit_textures[int(ch)]
		rect.stretch_mode = TextureRect.STRETCH_KEEP
		add_child(rect)
