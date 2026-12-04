extends Control

@export var digit_textures : Array[Texture2D]  
@export var spacing : int = 1
@export_enum("Left", "Center", "Right") var alignment : int = 1

func set_score(value: int):
	if digit_textures.size() < 10:
		push_error("ScoreCounter: Digit Textures needs 10 images")
		return

	for child in get_children():
		remove_child(child)
		child.queue_free()

	var digits : Array[Texture2D] = []
	var total_width : float = 0.0
	for ch in str(max(value, 0)):
		var tex : Texture2D = digit_textures[int(ch)]
		digits.append(tex)
		total_width += tex.get_width() + spacing
	total_width -= spacing

	var x : float = 0.0
	if alignment == 1:
		x = -total_width / 2.0
	elif alignment == 2:
		x = -total_width

	for tex in digits:
		var sprite := Sprite2D.new()
		sprite.texture = tex
		sprite.centered = false
		sprite.position = Vector2(x, 0)
		add_child(sprite)
		x += tex.get_width() + spacing
