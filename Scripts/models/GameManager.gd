extends Node
class_name GameManagerClass

# Máximo de 6 monstros no time
var dragons_team: Array = []
var battle_scene: PackedScene = preload("res://Scenes/ui/battleScene.tscn")
var battle_instance: Node = null
var current_state = GameState.EXPLORATION

var battle_round: Round
var enemy_round: Round

var enemy_controller: EnemyController 

enum GameState {EXPLORATION, BATTLE, MENU}
enum BattlePlayerAction {MOVE, ITEM, RUN, SWITCH}

func add_dragon(dragons: Dragon) -> void:
	if dragons_team.size() < 3:
		dragons_team.append(dragons)

func remove_dragon(index: int) -> void:
	if index >= 0 and index < dragons_team.size():
		dragons_team.remove_at(index)

func _ready() -> void:

	pass
	
func start_battle(enemy: EnemyController):
	enemy_controller = enemy
	enemy_controller.get_wild_battle()
	battle_instance = battle_scene.instantiate()

	get_tree().get_root().add_child(battle_instance)
	battle_instance.setup(GameManager.dragons_team[0], enemy_controller.current_dragon) # ou outro dragão

func submit_round(round: Round):
	battle_round = round
	enemy_round = enemy_controller.submit_round()
	return resolve_battle_round()

func resolve_battle_round():
	
	pass
