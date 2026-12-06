class_name Deck extends Resource

@export_storage var _id_position: int = 0

@export var name: String
@export var creation_time: float
@export var num_cards: int

var cards: Cards


static func new_deck(p_name: String)-> Deck:
	var deck := Deck.new()
	deck.name = p_name
	deck.num_cards = 0
	deck.cards = Cards.empty()
	deck.creation_time = Time.get_unix_time_from_system()
	return deck


func add_card(card: Card) -> void:
	card.id = _id_position
	_id_position += 1
	
	num_cards += 1
	
	cards.add(card)


func remove_card(card: Card) -> void:
	cards.remove(card)
	num_cards -= 1


func _to_string() -> String:
	return "Deck<name: %s, number of cards: %s>" % [name, cards.size()]
