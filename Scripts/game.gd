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
var died_at : int = 0
const PIPE_DELAY : int = 100 #Just the pipes delay.
const PIPE_RANGE : int = 200 #Distance between pipes
const GAP_MARGIN : int = 150 #Parameter, since the pipes were going pretty off..
const TOP_LIMIT : int = 0
#Main Body

func _ready():
	SCREEN_SIZE = get_window().size
	ground_height = $Ground.get_node("Parallax2D/Grass (Ground)").texture.get_height()
	new_game()

#New Game Func
func new_game():
	#reset var
	get_tree().paused = false
	$Pause_Resume/PauseButton.hide()
	game_running = false
	game_over = false
	score = 0
	scroll = 0
	$GameOver.hide()
	$GameStart.show()
	$Background.process_mode = Node.PROCESS_MODE_INHERIT
	$CanvasLayer/ScoreCounter.set_score(score)
	$CanvasLayer/ScoreCounter.hide()
	#Declarations Above
	
	for pipe in Pipes:
		pipe.queue_free()
	Pipes.clear()
	#generate initial pipes
	generate_pipes()
	$YellowFlappy.reset()
	$YellowFlappy.hide()
	
func _unhandled_input(event: InputEvent):
	if game_over == false:
		if event.is_action_pressed("Flap"):
			if game_running == false:
				start_game()
			else:
				if $YellowFlappy.flying:
					$YellowFlappy.flap()
	elif game_over == true:
		if event is InputEventKey and event.is_action_pressed("Flap") and Time.get_ticks_msec() - died_at > 500:
			new_game()


func start_game():
	$Pause_Resume/PauseButton.show()
	$GameStart.hide()
	game_running = true
	$YellowFlappy.flying = true
	$YellowFlappy.show()
	$YellowFlappy.flap()
	$PipeTimer.start() #Initial Pipe Timer
	$Ground/Parallax2D.autoscroll = Vector2(-SCROLL_SPEED * 60, 0)
	$CanvasLayer/ScoreCounter.show() 
	
func _process(delta):
	if game_running:
		for pipe in Pipes:
			pipe.position.x -= SCROLL_SPEED * 60 * delta
		#Frees the back pipes from the queue basically.
		#P.S AHHHHHHHHHHH MY BRAINS FRYING DUDE T-T
		while Pipes.size() > 0 and Pipes[0].position.x < -PIPE_DELAY:
			Pipes.pop_front().queue_free()
		check_top() 
	

#Pipes Timer
func _on_pipe_timer_timeout():
	generate_pipes()
	
#Pipe Func
func generate_pipes():
	var play_height : int = SCREEN_SIZE.y - ground_height #For clarity
	var pipe = pipes.instantiate()
	#Used Vector, since x and y type was kinda buggin me
	pipe.position = Vector2(
		SCREEN_SIZE.x + PIPE_DELAY,
		randi_range(GAP_MARGIN, play_height - GAP_MARGIN)
	)
	pipe.hit.connect(bird_hit)
	pipe.scored.connect(scored)
	add_child(pipe)
	Pipes.append(pipe)

func scored():
	score += 1
	$YellowFlappy/Score.play()
	$CanvasLayer/ScoreCounter.set_score(score)
	
#Checks if the bird goes up
func check_top():
	if $YellowFlappy.position.y < TOP_LIMIT:
		$PipeTimer.stop()
		$YellowFlappy.falling = true
		stop_game()
		game_running = false
		game_over = true

#Stops game.
func stop_game():
	if game_over:
		return
	$Pause_Resume/PauseButton.hide()
	game_running = false
	game_over = true
	$PipeTimer.stop()
	$YellowFlappy.flying = false
	$YellowFlappy/die.play()
	$GameOver.show_results(score)
	$GameOver.show()
	$Background.process_mode = Node.PROCESS_MODE_DISABLED
	$Ground/Parallax2D.autoscroll = Vector2(0, 0)
	$CanvasLayer/ScoreCounter.hide() 
	died_at = Time.get_ticks_msec()
	
func bird_hit():
	if game_over:
		return
	$YellowFlappy/HitPipes.play()
	$YellowFlappy.falling = true
	stop_game()

func _on_ground_hit():
	if game_over:
		return
	$YellowFlappy.falling = false
	$YellowFlappy/OnGroundHit.play()
	stop_game()


func _on_game_over_restart():
	new_game()
