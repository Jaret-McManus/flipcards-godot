class_name DeckSaveLoad

const _deck_save_path: String = "user://decks/"
const _card_save_path: String = "user://cards/"
const _file_type: String = "tres"
static var _save_deck_path_template: String = \
	_deck_save_path + "%s.{file_type}".format({"file_type": _file_type})
static var _save_card_path_template: String = \
	_card_save_path + "%s.{file_type}".format({"file_type": _file_type})


static func save_deck(deck: Deck) -> void:
	_ensure_dir_exists(_deck_save_path)
	
	var error := ResourceSaver.save(
		deck, _get_deck_path(deck)
	)
	if error != OK: printerr("Error saving deck: %s" % error_string(error))
	
	save_cards(deck)


static func save_cards(deck: Deck) -> void:
	_ensure_dir_exists(_card_save_path)
	
	var error := ResourceSaver.save(
		deck.cards, _get_cards_path(deck)
	)
	if error != OK: printerr("Error saving cards: %s" % error_string(error))


static func load_all_decks() -> Dictionary[StringName, Deck]:
	var files: PackedStringArray = ResourceLoader.list_directory(_deck_save_path)
	
	var decks: Dictionary[StringName, Deck] = {}
	for file: String in files:
		var path: String = _deck_save_path + file
		var deck: Deck = ResourceLoader.load(path) as Deck
		
		var deck_name: StringName = file.trim_suffix(".%s" % _file_type)
		decks.set(deck_name, deck)
	
	return decks


static func delete_deck(deck: Deck) -> void:
	var filename: String = _get_deck_path(deck)
	var global_path: String = ProjectSettings.globalize_path(filename)
	var error: Error = DirAccess.remove_absolute(global_path)
	
	if error != OK:
		push_error("Error deleting file: %s" % error_string(error))


static func populate_deck(deck: Deck) -> void:
	var cards_path: String = _get_cards_path(deck)
	var cards: Cards = ResourceLoader.load(cards_path)
	deck.cards = cards


static func _get_deck_path(deck: Deck) -> String:
	return _save_deck_path_template % deck.name


static func _get_cards_path(deck: Deck) -> String:
	return _save_card_path_template % (deck.name + "-cards")


static func _ensure_dir_exists(save_path: String) -> void:
	var global_path: String = ProjectSettings.globalize_path(save_path)
	if not DirAccess.dir_exists_absolute(global_path):
		DirAccess.make_dir_recursive_absolute(global_path)
