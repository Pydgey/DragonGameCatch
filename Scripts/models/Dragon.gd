extends Resource
class_name Dragon

@export var name: String
@export var level: int
@export var max_hp: int
@export var current_hp: int
@export var conditional_status: StatusCondition
@export var gender: int
@export var sprite: Texture2D
@export var element_type: DragonTypes.ElementalType
@export var stats := {
	"atk": 10,
	"def": 8,
	"spd": 12,
	"spdef": 12,
	"spatk": 12,
}
@export var moves: Array[Move] = []
@export var current_moves_ids: Array[int] = []

func LoadMoves():
	for id in current_moves_ids:
		var move_obj = Repo.get_move(id)
		var move = Move.new()
		move.createByObj(move_obj)
		moves.append(move) 
	pass

enum StatusCondition{
	EMPTY,
	POISON,
	FREEZY,
	PARALYZE,
	SLEEP
}
