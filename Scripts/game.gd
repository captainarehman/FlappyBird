#Declarations
extends Node2D
@export var pipes: PackedScene


#Variables
var game_running : bool
var game_over : bool
var scroll
var score
const SCROLL_SPEED : int = 4
var SCREEN_SIZE : Vector2i
var ground_height : int
var Pipes : Array
const PIPE_DELAY : int = 100
const PIPE_RANGE : int = 200

#Main Body

func _ready():
	SCREEN_SIZE = get_window().size
	ground_height = $Ground.get_node("Parallax2D/Grass (Ground)").texture.get_height()
	new_game()

#New Game Func
func new_game():
	#reset var
	game_running = false
	game_over = false
	score = 0
	scroll = 0
	Pipes.clear()
	#generate initial pipes
	generate_pipes()
	$YellowFlappy.reset()
	
func _input(event: InputEvent):
	if game_over == false:
		if event is InputEventMouseButton:
			print("click received, game_over=", game_over, " running=", game_running)
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if game_running == false:
					start_game()
				else:
					if $YellowFlappy.flying:
						$YellowFlappy.flap()
	
func start_game():
	print("start_game called")
	game_running = true
	$YellowFlappy.flying = true
	$YellowFlappy.flap()
	$PipeTimer.start() #Initial Pipe Timer
	
func _process(delta):
	for pipe in Pipes:
		pipe.position.x -= SCROLL_SPEED
	pass
	

#Pipes Timer
func _on_pipe_timer_timeout():
	generate_pipes()
	
#Pipe Func
func generate_pipes():
	var pipe = pipes.instantiate()
	pipe.position.x = SCREEN_SIZE.x + PIPE_DELAY
	pipe.position.y = (SCREEN_SIZE.y - ground_height) / 2 + randi_range(-PIPE_RANGE, PIPE_RANGE)
	pipe.hit.connect(bird_hit)
	add_child(pipe)
	Pipes.append(pipe)
	
func bird_hit():
	pass
	
