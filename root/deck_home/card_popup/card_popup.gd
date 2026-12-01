class_name CardPopup extends PanelContainer

signal submitted_add_card(side_a: String, side_b: String)
signal submitted_edit_card(card_view: CardView, side_a: String, side_b: String)
signal submitted_delete_card(card_view: CardView)
signal add_tag_submitted(tag: String)
signal remove_tag_submitted(tag: String)
signal close_popup()

const StringResult = Result.StringResult
const ObjectOption = Option.ObjectOption
const PopupMode = DeckHomeModel.PopupMode

@export_group("Internal Nodes")
@export var popup_title: Label

@export_group("Card Modfiying Section")
@export var card_modify_section: Control
@export var a_input: LineEdit
@export var a_error: Label

@export var b_input: LineEdit
@export var b_error: Label

@export var tag_input: LineEdit
@export var tag_error: Label
@export var tag_container: HFlowContainer

@export_group("Deleting Card Section")
@export var delete_display_section: Control
@export var delete_a_label: Label
@export var delete_b_label: Label

@export_group("Buttons")
@export var cancel_button: PaddedButton
@export var submit_button: PaddedButton
@export var delete_button: PaddedButton

var _g_any_error: bool = false
var _popup_mode: PopupMode
var _current_editing_card_view: Option.ObjectOption


func setup_edit_card_popup(card_view: CardView) -> void:
	_popup_mode = PopupMode.EDIT_CARD
	popup_title.text = "Edit Card"
	_current_editing_card_view = ObjectOption.some(card_view)
	
	_switch_to_modify_ui()
	
	a_input.text = card_view.card.side_a_text
	b_input.text = card_view.card.side_b_text
	tag_input.text = ""
	
	_populate_card_tags(card_view.card)
	_clear_all_error_labels()
	
	submit_button.text = "Edit Card"
	
	a_input.grab_focus()


func setup_add_card_popup() -> void:
	_popup_mode = PopupMode.ADD_CARD
	popup_title.text = "Add New Card"
	
	_switch_to_modify_ui()
	
	a_input.text = ""
	b_input.text = ""
	tag_input.text = ""
	
	_clear_all_error_labels()
	
	submit_button.text = "Add Card"
	
	a_input.grab_focus()


func setup_delete_card_popup(card_view: CardView) -> void:
	_popup_mode = PopupMode.DELETE_CARD
	popup_title.text = "Delete Card"
	_current_editing_card_view = ObjectOption.some(card_view)
	
	_switch_to_delete_ui()
	
	delete_a_label.text = card_view.side_a_label.text
	delete_b_label.text = card_view.side_b_label.text
	
	cancel_button.inner_button.grab_focus()


func add_tag(tag: String) -> void:
	var tag_view: TagView = TagView.create(tag)
	tag_view.close_button.pressed.connect(
		remove_tag_submitted.emit.bind(tag)
	)
	tag_input.clear()
	tag_container.add_child(tag_view)


func remove_tag(tag: String) -> void:
	for tag_view: TagView in tag_container.get_children():
		if tag_view.tag == tag:
			tag_container.remove_child(tag_view)
			return


func _on_add_tag_submitted() -> void: add_tag_submitted.emit(tag_input.text)


func _on_submit() -> void:
	_g_any_error = false
	
	var a_text_result := _clean_and_validate_input(a_input.text, "A")
	_set_error_from_result(a_error, a_text_result)
	
	var b_text_result := _clean_and_validate_input(b_input.text, "B")
	_set_error_from_result(b_error, b_text_result)
	
	if not _g_any_error and _popup_mode == PopupMode.ADD_CARD:
		submitted_add_card.emit(a_text_result.value, b_text_result.value)
	elif not _g_any_error and _popup_mode == PopupMode.EDIT_CARD:
		var card_view_to_edit: CardView = _current_editing_card_view.value as CardView
		submitted_edit_card.emit(
			card_view_to_edit,
			a_text_result.value,
			b_text_result.value
		)
		_current_editing_card_view = ObjectOption.none()


func _on_cancel() -> void: close_popup.emit()


func _on_delete() -> void: 
	var card_view_to_delete: CardView = _current_editing_card_view.value as CardView
	submitted_delete_card.emit(card_view_to_delete)


func _clear_all_error_labels() -> void:
	a_error.text = ""
	b_error.text = ""
	tag_error.text = ""


func _switch_to_delete_ui() -> void:
	card_modify_section.visible = false
	delete_display_section.visible = true
	submit_button.visible = false
	delete_button.visible = true


func _switch_to_modify_ui() -> void:
	card_modify_section.visible = true
	delete_display_section.visible = false
	submit_button.visible = true
	delete_button.visible = false


func _populate_card_tags(card: Card) -> void:
	for tag: String in card.tags:
		var tag_view: TagView = TagView.create(tag)
		tag_view.close_button.pressed.connect(
			remove_tag_submitted.emit.bind(tag)
		)
		tag_container.add_child(tag_view)


func _clean_and_validate_input(string: String, side: String) -> StringResult:
	var cleant_string: String = StringUtils.clean(string)
	if not cleant_string: return StringResult.err("Side %s cannot be empty!" % side)
	
	return StringResult.ok(string)


func _set_error(error: Label, error_msg: String) -> void:
	error.text = error_msg
	error.visible = true


func _set_error_from_result(error: Label, result: StringResult) -> void:
	_set_error(error, result.error_msg)
	error.visible = result.has_error
	_g_any_error = _g_any_error || result.has_error
