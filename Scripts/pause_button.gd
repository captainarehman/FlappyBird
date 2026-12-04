extends TextureButton

@export var pause_normal : Texture2D
@export var pause_hover  : Texture2D
@export var pause_pressed : Texture2D
@export var resume_normal : Texture2D
@export var resume_hover : Texture2D
@export var resume_pressed : Texture2D

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS   # keeps the button clickable while paused
	pressed.connect(_on_pressed)
	_update_icon()

func _on_pressed():
	get_tree().paused = not get_tree().paused
	_update_icon()

func _update_icon():
	if get_tree().paused:
		texture_normal = resume_normal
		texture_hover = resume_hover
		texture_pressed = resume_pressed
	else:
		texture_normal = pause_normal
		texture_hover = pause_hover
		texture_pressed = pause_pressed
