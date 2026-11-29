class_name Score extends Resource

enum Rating { A, B, C, D, F, UNRATED }
enum Confidence { CONFIDENT, MODERATE, NOT_CONFIDENT, NEEDS_WORK }

const SubmissionType = Card.SubmissionType

@export var easy_count: int = 0
@export var medium_count: int = 0
@export var hard_count: int = 0
@export var dont_know_count: int = 0
@export var practice_count: int = 0


static func new_score() -> Score:
	var score: Score = Score.new()
	return score


func add_submission(type: SubmissionType) -> void:
	match type:
		SubmissionType.EASY:
			easy_count += 1
		SubmissionType.MEDIUM:
			medium_count += 1
		SubmissionType.HARD:
			hard_count += 1
		SubmissionType.DONT_KNOW:
			dont_know_count += 1
		_: assert(false, "Unkown card submission type")
	
	# match statement may possibly fail
	# so update total count afterwards
	practice_count += 1


func get_grade() -> float:
	assert(practice_count != 0, "Cannot get grade without submissions!")
	var percent_incorrect: float = float(dont_know_count) / float(practice_count)
	return (1 - percent_incorrect) * 100


func get_rating() -> Rating:
	if practice_count == 0: return Rating.UNRATED
	
	var rating_percentage: float = get_grade()
	
	match rating_percentage:
		var percentage when percentage >= 90.0: return Rating.A
		var percentage when percentage >= 80.0: return Rating.B
		var percentage when percentage >= 70.0: return Rating.C
		var percentage when percentage >= 65.0: return Rating.D
		_: return Rating.F


func get_rating_string() -> String:
	match get_rating():
		Rating.A: return "A"
		Rating.B: return "B"
		Rating.C: return "C"
		Rating.D: return "D"
		Rating.F: return "F"
		_: return "unrated"


func _to_string() -> String:
	return "<Score#{rid}: %d|%d|%d|%d>".format({
		"rid": get_rid()
	}) % [easy_count, medium_count, hard_count, dont_know_count]
