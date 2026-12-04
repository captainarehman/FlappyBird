extends CanvasLayer
signal restart
const SAVE_PATH : String = "user://highscore.cfg"
const MEDAL_SCORES : Array[int] = [10, 20, 30, 40]  

@export var medal_textures : Array[Texture2D]   

@onready var current_counter = $TextureAll/ScoreBoard/CurrentScore
@onready var best_counter = $TextureAll/ScoreBoard/BestScore
@onready var medal = $TextureAll/ScoreBoard/Medal


func show_results(score: int):
	var best : int = load_best()
	if score > best:
		best = score
		save_best(best)
	current_counter.set_score(score)
	best_counter.set_score(best)
	show_medal(score)

func show_medal(score: int):
	var tier : int = -1
	for i in MEDAL_SCORES.size():
		if score >= MEDAL_SCORES[i]:
			tier = i
	if tier == -1 or tier >= medal_textures.size():
		medal.hide()
	else:
		medal.texture = medal_textures[tier]
		medal.show()

func load_best() -> int:
	var cfg = ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return 0
	return int(cfg.get_value("score", "best", 0))

func save_best(value: int):
	var cfg = ConfigFile.new()
	cfg.set_value("score", "best", value)
	cfg.save(SAVE_PATH)

func _on_restart_button_pressed():
	restart.emit()
