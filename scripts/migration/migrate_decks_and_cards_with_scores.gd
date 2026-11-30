@tool
extends EditorScript


func _run() -> void:
	var decks := DeckSaveLoad.load_all_decks()
	for deck: Deck in decks.values():
		_update_deck_with_creation_time(deck)
		print("Updated deck (%s) to be 'created' now" % deck.name)
	
	for deck: Deck in decks.values():
		for card: Card in deck.cards:
			_update_card_with_creation_time(card)
		print("Updated all cards with times in deck: %s" % deck.name)
		DeckSaveLoad.save_deck(deck)
		print("deck saved...\n")


func _update_deck_with_creation_time(deck: Deck) -> void:
	deck.creation_time = Time.get_unix_time_from_system()


func _update_card_with_creation_time(card: Card) -> void:
	var timestamp: float = Time.get_unix_time_from_system()
	card.creation_time = timestamp
	card.last_modified_time = timestamp
	card.last_score_updated_time = timestamp
