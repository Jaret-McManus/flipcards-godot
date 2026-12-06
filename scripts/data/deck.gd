class_name Deck extends Resource

@export_storage var _id_position: int = 0

@export var name: String
@export var card_map: Dictionary[int, Card]
@export var creation_time: float


static func new_deck(p_name: String)-> Deck:
	var deck := Deck.new()
	deck.name = p_name
	deck.card_map = {}
	deck.creation_time = Time.get_unix_time_from_system()
	return deck


func add_card(card: Card) -> void:
	card.id = _id_position
	_id_position += 1
	card_map.set(card.id, card)


func _to_string() -> String:
	return "Deck<name: %s, number of cards: %s>" % [name, card_map.size()]
