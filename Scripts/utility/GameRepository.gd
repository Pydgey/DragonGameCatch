extends Node
class_name  GameRepository

var dex = {}
var moves = {}
var habilities = {}

func load_habilities():
	var file = FileAccess.open("res://Scripts/data/dex.json", FileAccess.READ)
	if file:
		habilities = JSON.parse_string(file.get_as_text())

func get_hability(id: int) -> Dictionary:
	for item in habilities:
		if item["id"] == id:
			return item
	return {}
	
func load_dragons():
	var file = FileAccess.open("res://Scripts/data/dex.json", FileAccess.READ)
	if file:
		dex = JSON.parse_string(file.get_as_text())

func get_dragon(dragon_id: int) -> Dictionary:
	for drag in dex:
		if drag["id"] == dragon_id:
			return drag
	return {}

func get_random_dragon() -> Dictionary:
	if dex.is_empty():
		return {}
		
	var random_index = randi_range(0, dex.size() - 1)
	return dex[random_index]
	
func load_moves():
	var file = FileAccess.open("res://Scripts/data/moves.json", FileAccess.READ)
	if file:
		moves = JSON.parse_string(file.get_as_text())	
		
func get_move(move_id: int) -> Dictionary:
	for move in moves:
		if move["id"] == move_id:
			return move
	return {}

func _ready() -> void:
	load_dragons()
	#load_habilities()
	load_moves()
