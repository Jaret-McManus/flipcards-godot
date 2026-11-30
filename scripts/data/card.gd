class_name Card extends Resource

enum SubmissionType { EASY, MEDIUM, HARD, DONT_KNOW }

@export var side_a_text: String
@export var side_b_text: String

@export var creation_time: float
@export var last_modified_time: float
@export var last_score_updated_time: float

# scores
@export var score: Score


static func new_card(p_side_a_text: String, p_side_b_text: String) -> Card:
	var card: Card = Card.new()
	card.side_a_text = p_side_a_text
	card.side_b_text = p_side_b_text
	card.score = Score.new_score()
	
	var now: float = Time.get_unix_time_from_system()
	card.creation_time = now
	card.last_modified_time = now
	card.last_score_updated_time = now
	
	return card


func update(p_side_a_text: String, p_side_b_text: String) -> void:
	side_a_text = p_side_a_text
	side_b_text = p_side_b_text
	last_modified_time = Time.get_unix_time_from_system()


func update_score(type: SubmissionType) -> void:
	score.add_submission(type)
	last_score_updated_time = Time.get_unix_time_from_system()


func _to_string() -> String:
	return "Card:<%s|%s>" % [side_a_text, side_b_text]
