extends Node

const HIGH_SCORE_FILE_PATH: String = "user://jenga.dat"

var game_over: bool = false
var high_score: int = 0

var score: int = 0:
	get:
		return score
	set(value):
		score = value
		if value > high_score:
			high_score = value
			save_high_score()


func save_high_score() -> void:
	var file: FileAccess = FileAccess.open_encrypted_with_pass(
		HIGH_SCORE_FILE_PATH, FileAccess.WRITE, Utils.hash_string(Constants.file_password)
	)
	if file:
		file.store_32(high_score)
		file.close()


func load_high_score() -> void:
	var file: FileAccess = FileAccess.open_encrypted_with_pass(
		HIGH_SCORE_FILE_PATH, FileAccess.READ, Utils.hash_string(Constants.file_password)
	)
	if file:
		high_score = file.get_32()
		file.close()
