class_name DeckHomeModel extends Node

signal open_add_card_popup()
signal open_edit_card_popup(card_view_to_edit: CardView)
signal open_delete_card_popup(card_view_to_delete: CardView)
signal popup_tag_error_updated(error_message: String)
signal popup_tag_added(tag: String)
signal popup_tag_deleted(tag: String)
signal close_popup()

signal card_added(card: Card)
signal card_deleted()

signal practice_error_updated(new_text: String)
signal transition_to_practice()

const CARD_SCENE := preload("uid://dg7cio7p6lin5")
const ObjectOption = Option.ObjectOption

enum PopupMode { CLOSED, ADD_CARD, EDIT_CARD, DELETE_CARD }

var deck: Deck
var current_card_view: CardView

var popup_mode: PopupMode
var popup_tags: Array[String] = []

var _practice_error: String


func setup(p_deck: Deck) -> void: deck = p_deck


func is_popup_open() -> bool: return popup_mode != PopupMode.CLOSED


func set_popup_mode(
	p_popup_mode: PopupMode, card_view_option: ObjectOption = ObjectOption.none()
) -> void:
	popup_mode = p_popup_mode
	
	if popup_mode == PopupMode.CLOSED:
		close_popup.emit()
	elif popup_mode == PopupMode.ADD_CARD:
		open_add_card_popup.emit()
	elif popup_mode == PopupMode.EDIT_CARD:
		assert(card_view_option.is_some())
		var card_view: CardView = card_view_option.value as CardView
		current_card_view = card_view
		popup_tags = card_view.card.tags
		open_edit_card_popup.emit(card_view)
	elif popup_mode == PopupMode.DELETE_CARD:
		assert(card_view_option.is_some())
		var card_view: CardView = card_view_option.value as CardView
		current_card_view = card_view
		open_delete_card_popup.emit(card_view)
	else: 
		assert(false, "Popup mode (%s) not supported" % popup_mode)


func add_card(card: Card) -> void:
	deck.add_card(card)
	DeckSaveLoad.save_deck(deck)
	card_added.emit(card)


func update_card(
	card: Card, side_a: String, side_b: String, tags: Array[String]
) -> void:
	card.update_text(side_a, side_b)
	card.update_tags(tags)
	DeckSaveLoad.save_deck(deck)


func delete_card(card: Card) -> void:
	deck.card_map.erase(card.id)
	DeckSaveLoad.save_deck(deck)
	card_deleted.emit()

#region Tags
func set_practice_error(text: String) -> void:
	_practice_error = text
	practice_error_updated.emit(_practice_error)
	
	if not _practice_error: transition_to_practice.emit()


func has_popup_tag(tag: String) -> bool: return tag in popup_tags


func set_popup_add_tag_error(failure_message: String) -> void: 
	popup_tag_error_updated.emit(failure_message)


func delete_popup_tag(tag: String) -> void:
	popup_tags.erase(tag)
	popup_tag_deleted.emit(tag)


func add_popup_tag(tag: String) -> void:
	popup_tags.append(tag)
	popup_tag_error_updated.emit("")
	popup_tag_added.emit(tag)
#endregion
