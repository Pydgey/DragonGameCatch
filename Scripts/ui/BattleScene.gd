extends CanvasLayer

var player_dragon: Dragon
var enemy_dragon: Dragon
var player_turn := true
var round = Round.new()

@onready var player_icon = $playerDragon
@onready var enemy_icon = $enemyDragon
@onready var player_hp = $playerDragonHp
@onready var enemy_hp = $enemyDragonhp
@onready var msg_box = $messageBox
@onready var actionsTable = $actions
@onready var movesTable = $moves

#player dragon moves:
@onready var move1 = $moves/HBoxContainer/VBoxContainer/atq1
@onready var move2 = $moves/HBoxContainer/VBoxContainer/atq2
@onready var move3 = $moves/HBoxContainer/VBoxContainer2/atq3
@onready var move4 = $moves/HBoxContainer/VBoxContainer2/atq4

func setup(player: Dragon, enemy: Dragon):
	player_dragon = player
	enemy_dragon = enemy

	player_icon.texture = player.sprite
	enemy_icon.texture = enemy.sprite
	player_hp.max_value = player.max_hp
	player_hp.value = player.current_hp
	enemy_hp.max_value = enemy.max_hp
	enemy_hp.value = enemy.current_hp
	
	move1.text = player.moves[0].name
	move2.text = player.moves[1].name
	move3.text = player.moves[2].name
	move4.text = player.moves[3].name

	round.dragon = player
	round.enemy = enemy
		
	msg_box.text = "%s apareceu!" % enemy.name


func _on_bt_atack_pressed() -> void:
	actionsTable.hide()
	movesTable.show()
	pass # Replace with function body.

func _on_back_pressed() -> void:
	movesTable.hide()
	actionsTable.show()
	pass # Replace with function body.
	
func _on_bt_switch_pressed() -> void:
	pass # Replace with function body.


func _on_bt_bag_pressed() -> void:
	pass # Replace with function body.


func _on_bt_run_pressed() -> void:
	msg_box.text = "Você fugiu da batalha!"
	await get_tree().create_timer(1.5).timeout
	queue_free()
	GameManager.current_state = GameManager.GameState.EXPLORATION
	pass # Replace with function body.

func end_battle(win: bool):
	if win:
		msg_box.text = "%s foi derrotado!" % enemy_dragon.name
	else:
		msg_box.text = "%s desmaiou!" % player_dragon.name

	await get_tree().create_timer(2).timeout
	queue_free()
	GameManager.current_state = GameManager.GameState.EXPLORATION


func _on_atq_1_pressed() -> void:
	round.action = Round.ActionType.MOVE
	round.itemId = 0
	round.move = player_dragon.moves[0]
	
	pass # Replace with function body.
