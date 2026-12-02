#Declarations
extends CharacterBody2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

#Declared Variables
const GRAVITY: int = 1000
const MAX_VEL: int = 600
const FLAP_SPEED: int = -500
var flying: bool = false
var falling: bool = false
const START_POS = Vector2(100, 400)

#Calls the reset func
func _ready():
	reset()
	
func reset(): #reset func
	falling = false
	flying = false
	position = START_POS
	set_rotation(0)

#Main process of the bird, 60 FPS. 
func _physics_process(delta):
	if flying or falling:
		velocity.y = GRAVITY * delta
		
		if velocity.y > MAX_VEL:
			velocity.y = MAX_VEL
		
		if flying:
			set_rotation(deg_to_rad(velocity.y*0.05))
			animated_sprite.play()
		elif falling:
			set_rotation(PI/2)
			animated_sprite.stop()
		
		move_and_collide(velocity * delta)
	else:
		animated_sprite.stop()

#Flap Function
func flap():
	velocity.y = FLAP_SPEED
	
	
