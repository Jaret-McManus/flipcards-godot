class_name DeckHomeController extends Node

const PopupMode = DeckHomeModel.PopupMode
const ObjectOption = Option.ObjectOption

var model: DeckHomeModel


func _input(event: InputEvent) -> void:
	if event.is_action(&"ui_cancel") and model.is_popup_open():
		_on_cancel_pressed()


func setup(p_model: DeckHomeModel) -> void: model = p_model


func _on_cancel_pressed() -> void: model.set_popup_mode(PopupMode.CLOSED)


func on_add_card_pressed() -> void: model.set_popup_mode(PopupMode.ADD_CARD)


## intended to be injected into each card view
func on_edit_card_pressed(card_view: CardView) -> void:
	model.set_popup_mode(PopupMode.EDIT_CARD, ObjectOption.some(card_view))


func on_delete_card_pressed(card_view: CardView) -> void:
	model.set_popup_mode(PopupMode.DELETE_CARD, ObjectOption.some(card_view))


func on_add_card_submit(a_text: String, b_text: String) -> void:
	model.set_popup_mode(PopupMode.CLOSED)
	
	var tags: Array[String] = model.popup_tags
	var new_card: Card = Card.new_card(a_text, b_text, tags)
	
	model.popup_tags = []
	model.add_card(new_card)


func on_edit_card_submit(
	card_view: CardView, side_a: String, side_b: String
) -> void:
	var tags: Array[String] = model.popup_tags
	model.set_popup_mode(PopupMode.CLOSED)
	model.update_card(card_view.card, side_a, side_b, tags)
	card_view.update_from_card()


func on_delete_card_submit(card_view: CardView) -> void:
	model.set_popup_mode(PopupMode.CLOSED)
	model.delete_card(card_view.card)


func on_start_practice_button_pressed() -> void:
	if model.deck.card_map.size() == 0:
		model.set_practice_error("No cards to practice! Try Adding some!")
	else:
		model.set_practice_error("")


#region Popup Tags
func on_popup_delete_tag_submitted(tag: String) -> void:
	assert(model.has_popup_tag(tag))
	model.delete_popup_tag(tag)
	

func on_popup_add_tag_submitted(tag: String) -> void:
	var cleant_tag: String = StringUtils.clean(tag)
	if not cleant_tag: 
		model.set_popup_add_tag_error("Tags cannot be empty!")
		return
	
	if model.has_popup_tag(cleant_tag): 
		model.set_popup_add_tag_error("Tag already in list!")
		return
	
	model.add_popup_tag(cleant_tag)
#endregion
