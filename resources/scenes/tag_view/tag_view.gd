class_name TagView extends MarginContainer

const TAG_VIEW_SCENE = preload("uid://bto1w8xng0xjr")

var tag: String: set = _set_tag

@export var label: Label
@export var close_button: TextureButton


static func create(p_tag: String) -> TagView:
	var tag_view: TagView = TAG_VIEW_SCENE.instantiate()
	tag_view._set_tag(p_tag)
	return tag_view


func _set_tag(p_tag: String) -> void:
	tag = p_tag
	label.text = p_tag
