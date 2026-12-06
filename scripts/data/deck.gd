class_name Deck extends Resource

@export_storage var id_position: int = 0

@export var name: String
@export var cards: Array[Card]
@export var creation_time: float


static func new_deck(p_name: String)-> Deck:
	var deck := Deck.new()
	deck.name = p_name
	deck.cards = []
	deck.creation_time = Time.get_unix_time_from_system()
	return deck


func add_card(card: Card) -> void:
	card.id = id_position
	id_position += 1
	cards.append(card)


func _to_string() -> String:
	return "Deck<name: %s, number of cards: %s>" % [name, cards.size()]
