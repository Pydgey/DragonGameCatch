extends Node2D

@export var battle_chance: int = 10
@export var cooldown_tries: float = 1.5

var can_battle := true
var inside_grass := false

func _ready():
	randomize()

func _on_area_2d_body_entered(body: Node2D) -> void:
	inside_grass = true
	if(can_battle):
		try_battle()

func _on_area_2d_body_exited(body: Node2D) -> void:
	inside_grass = false
	can_battle = true

func try_battle():
	if not can_battle:
		return

	can_battle = false  # inicia cooldown

	var sort = randi() % 100
	print("🎲 Chance sorteada:", sort)

	if sort < battle_chance:
		print("👾 Encontro selvagem iniciado!")
		can_battle = false
		
		var enemy_controller = EnemyController.new()
		
		GameManager.start_battle(enemy_controller)
		GameManager.current_state = GameManager.GameState.BATTLE

	await get_tree().create_timer(cooldown_tries).timeout
	can_battle = true
		
