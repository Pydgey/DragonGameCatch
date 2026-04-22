extends Resource
class_name EnemyController

var team: Array[Dragon] = []
var current_dragon: Dragon
#var items: Array[Item] = []


func submit_round():
	var round = Round.new()
	round.action = Round.ActionType.MOVE
	round.itemId = 0
	round.move = current_dragon.moves[0]
	pass
	
func set_current_dragon():
	current_dragon = team[0]
	
func get_wild_battle():
	var dragon = create_enemy()
	team.assign([dragon])
	set_current_dragon()
	pass

func create_enemy():
	var dex = Repo.get_random_dragon();
	var dragon = Dragon.new()
	dragon.name = dex["name"]
	dragon.level = 7
	dragon.sprite = DragonTypes.get_dragon_sprite(dex["id"])
	dragon.current_moves_ids.assign([1, 53, 14, 17]) 
	dragon.LoadMoves()

	return dragon
