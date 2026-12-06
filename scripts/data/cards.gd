class_name Cards extends Resource

@export var map: Dictionary[int, Card]


static func empty() -> Cards:
	var cards: Cards = Cards.new()
	cards.map = {}
	return cards


func add(card: Card) -> void:
	map.set(card.id, card)


func remove(card: Card) -> void:
	map.erase(card.id)


func size() -> int:
	return map.size()


func to_array() -> Array[Card]:
	return map.values()
