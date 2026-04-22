extends Control

@onready var vbox_dragons = $NinePatchRect/VBoxDragons

# Carrega a cena DragonSlot como PackedScene
var DragonSlotScene = preload("res://Scenes/ui/dragonSlot.tscn")
@onready var detail_panel = $NinePatchRect/DragonDetailPanel

func _ready():
	populate_team()

func populate_team():
	# Limpa os slots atuais
	clear_slots()
	# Itera sobre os dragões da equipe
	for dragon in GameManager.dragons_team:
		var slot = DragonSlotScene.instantiate()
		slot.set_dragon(dragon)
		slot.connect("dragon_selected", Callable(self, "_on_dragon_selected"))
		vbox_dragons.add_child(slot)


func clear_slots():
	for child in vbox_dragons.get_children():
		child.queue_free()


func _on_dragon_selected(dragon: Dragon):
	detail_panel.show_dragon(dragon)
