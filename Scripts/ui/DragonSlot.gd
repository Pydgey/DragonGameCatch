extends NinePatchRect

@onready var name_label = $VBoxContainer/HBoxContainer/VBoxContainer/HBoxContainer/name
@onready var level_label = $VBoxContainer/HBoxContainer/VBoxContainer/level
@onready var icon = $VBoxContainer/HBoxContainer/Control/icon
@onready var hp_bar = $VBoxContainer/hp
@onready var hp_value = $VBoxContainer/hp/hp_value
@onready var elemental_icon = $VBoxContainer/HBoxContainer/VBoxContainer/HBoxContainer/elementalIcon

var _dragon: Dragon

signal dragon_selected(dragon: Dragon)

func set_dragon(dragon: Dragon) -> void:
	_dragon = dragon
	

func _ready() -> void:
	if _dragon != null:
		name_label.text = _dragon.name
		level_label.text = "Nv. %d" % _dragon.level
		icon.texture = _dragon.sprite
		hp_bar.max_value = _dragon.max_hp
		hp_bar.value = _dragon.current_hp
		hp_value.text = str(_dragon.current_hp) + "/" + str(_dragon.max_hp)
		elemental_icon.texture = DragonTypes.get_icon_for(_dragon.element_type)

	

func _gui_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("dragon_selected", _dragon)
