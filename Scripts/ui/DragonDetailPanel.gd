extends TabContainer

@onready var icon = $geral/Control/icon
@onready var name_label = $geral/HBoxContainer/name
@onready var type_label = $geral/HBoxContainer/type
@onready var level_label = $geral/HBoxContainer/level
@onready var atk_label = $geral/MarginContainer/stats/ataq
@onready var def_label = $geral/MarginContainer/stats/def
@onready var spd_label = $geral/MarginContainer/stats/spd
@onready var spatk_label = $geral/MarginContainer/stats/spatak
@onready var spdef_label = $geral/MarginContainer/stats/spdef
@onready var hp_label = $geral/MarginContainer/stats/hp
@onready var move_desc = $skills/desc
@onready var move_labels := [
	$skills/ataq1,
	$skills/ataq2,
	$skills/ataq3,
	$skills/ataq4
]

func show_dragon(dragon: Dragon):
	icon.texture = dragon.sprite
	name_label.text = dragon.name
	type_label.texture = DragonTypes.get_icon_for(dragon.element_type)
	level_label.text = "NV. %d" % dragon.level
	atk_label.text = "%d" % dragon.stats["atk"]
	def_label.text = "%d" % dragon.stats["def"]
	spd_label.text = "%d" % dragon.stats["spd"]
	spatk_label.text = "%d" % dragon.stats["spatk"]
	spdef_label.text = "%d" % dragon.stats["spdef"]
	hp_label.text = str(dragon.max_hp)

	for i in range(4):
		move_labels[i].text = dragon.moves[i].name if i < dragon.moves.size() else "-"
