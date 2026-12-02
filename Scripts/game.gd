#Declarations
extends Node2D

#Variables
var game_running : bool
var game_over : bool
var scroll
var score
const SCROLL_SPEED : int = 4
var SCREEN_SIZE : Vector2i
var ground_height : int
var pipes : Array
const PIPE_DELAY : int = 100
const PIPE_RANGE : int = 200

#Main Body

func _ready():
	SCREEN_SIZE = get_window().size
	new_game()

#New Game Func
func new_game():
	#reset var
	game_running = false
	game_over = false
	score = 0
	scroll = 0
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
	
func _process(delta):
	if game_running:
		scroll += SCROLL_SPEED
		#reset scroll
		if scroll >= SCREEN_SIZE.x:
			scroll = 0
		#Move Ground
		$Ground.position.x = -scroll 
	pass
	
