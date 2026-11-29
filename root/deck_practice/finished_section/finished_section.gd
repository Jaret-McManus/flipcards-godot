@tool
class_name PracticeFinishedSection extends VBoxContainer

@export_group("Control Parameters")
@export_range(0, INT64_MAX, 1) var chart_height: int = 650:
	set = _set_chart_height
@export_range(0, INT64_MAX, 1) var bar_width: int = 100:
	set = _set_bar_width

@export_group("Internal Nodes")
@export var rating_label: Label
@export var chart_container: HBoxContainer
@export var dont_know_bar: Panel
@export var hard_bar: Panel
@export var medium_bar: Panel
@export var easy_bar: Panel
@export var graph_label: Label

#func _ready() -> void:
	#_set_bar_width(bar_width)
func set_score(score: Score) -> void:
	rating_label.text = "Rating %s: %.2f%%" % [score.get_rating_string(), score.get_grade()]
	
	var practice_count: float = float(score.practice_count)
	var dont_know_percentage: float = float(score.dont_know_count) / practice_count
	var hard_percentage: float = float(score.hard_count) / practice_count
	var medium_percentage: float = float(score.medium_count) / practice_count
	var easy_percentage: float = float(score.easy_count) / practice_count
	
	var max_bar_height: float = chart_height - graph_label.size.y
	print("max bar height: %s" % max_bar_height)
	print("Dont know percentage: %s" % dont_know_percentage)
	print("Hard percentage: %s" % hard_percentage)
	print("Medium percentage: %s" % medium_percentage)
	print("Easy percentage: %s" % easy_percentage)
	
	dont_know_bar.custom_maximum_size.y = max_bar_height * dont_know_percentage
	hard_bar.custom_maximum_size.y = max_bar_height * hard_percentage
	medium_bar.custom_maximum_size.y = max_bar_height * medium_percentage
	easy_bar.custom_maximum_size.y = max_bar_height * easy_percentage


func _set_chart_height(height: int) -> void:
	chart_height = height
	if not chart_container: return
	chart_container.custom_minimum_size.y = height


func _set_bar_width(width: int) -> void:
	bar_width = width
	if not chart_container: return
	dont_know_bar.custom_minimum_size.x = width
	hard_bar.custom_minimum_size.x = width
	medium_bar.custom_minimum_size.x = width
	easy_bar.custom_minimum_size.x = width
