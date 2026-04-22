extends Resource
class_name Round

@export var action: ActionType
@export var itemId: int
@export var move: Move
@export var dragon: Dragon
@export var switch: Dragon
@export var enemy: Dragon

enum ActionType {
	MOVE,
	ITEM,
	SWITCH,
	RUN	
}
