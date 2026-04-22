extends Node2D

@onready var menu_holder = $CanvasLayer/MenuHolder
var menu_instance: Node = null
var menu_scene := preload("res://Scenes/ui/dragonTeamMenu.tscn")

func _input(event):
	if Input.is_action_just_pressed("menu"):
		if(GameManager.current_state == GameManager.GameState.BATTLE):
			return
			
		toggle_menu()

func toggle_menu():
	if menu_instance:
		menu_instance.queue_free()
		menu_instance = null
		GameManager.current_state = GameManager.GameState.EXPLORATION
	else:
		menu_instance = menu_scene.instantiate()
		menu_holder.add_child(menu_instance)
		GameManager.current_state = GameManager.GameState.MENU
	

func _ready() -> void:
	var draco = Dragon.new()
	draco.name = "DracoFlame"
	draco.gender = 1
	draco.level = 7
	draco.max_hp = 35
	draco.current_hp = 35
	draco.sprite = preload("res://Sprites/Dragons/lugia.png")
	draco.element_type = DragonTypes.ElementalType.FIRE
	draco.current_moves_ids.assign([1, 53, 14, 17]) 
	draco.LoadMoves()
	GameManager.add_dragon(draco)
	
	var draco2 = Dragon.new()
	draco2.name = "fagulinha"
	draco2.gender = 2
	draco2.level = 5
	draco2.max_hp = 55
	draco2.current_hp = 35
	draco2.sprite = preload("res://Sprites/Dragons/lugia.png")
	draco2.element_type = DragonTypes.ElementalType.WATER
	draco2.current_moves_ids.assign([1, 58, 23, 17])
	draco2.LoadMoves()
	GameManager.add_dragon(draco2)
	
