extends Node
class_name DragonTypes

enum ElementalType {
	FIRE,
	WATER,
	GRASS,
	GROUND,
	ELECTRIC,
	WIND,
	DARK,
	PSICHIC
}
static var TypeByNumber := {
	1: ElementalType.FIRE,
	2: ElementalType.WATER,
	3: ElementalType.GRASS,
	4: ElementalType.GROUND,
	5: ElementalType.ELECTRIC,
	6: ElementalType.WIND,
	7: ElementalType.DARK,
	8: ElementalType.PSICHIC
}
static var TypeStringByNumber := {
	1: "Fogo",
	2: "Agua",
	3: "Grama",
	4: "Terra",
	5: "Eletrico",
	6: "Vento",
	7: "Escuridão",
	8: "Mentalista"
}

static var ICONS := {
	ElementalType.FIRE: preload("res://Sprites/Icons/fire.png"),
	ElementalType.WATER: preload("res://Sprites/Icons/water.png"),
	ElementalType.GRASS: preload("res://Sprites/Icons/grass.png"),
	ElementalType.GROUND:preload("res://Sprites/Icons/ground.png"),
	ElementalType.ELECTRIC: preload("res://Sprites/Icons/eletric.png"),
	ElementalType.WIND:preload("res://Sprites/Icons/wind.png"),
	ElementalType.DARK:preload("res://Sprites/Icons/dark.png"),
	ElementalType.PSICHIC:preload("res://Sprites/Icons/psichic.png"),
}

static var DragonSprites := {
	1: preload("res://Sprites/Dragons/demo/demo_fire.png"),
	2: preload("res://Sprites/Dragons/demo/demo_agua.png"),
	3: preload("res://Sprites/Dragons/demo/demo_grass.png"),
	4: preload("res://Sprites/Dragons/demo/demo_ground.png"),
}
static func get_dragon_sprite(id: int) -> Texture2D:
	return DragonSprites.get(id, null)

static func get_icon_for(type_enum: ElementalType) -> Texture2D:
	return ICONS.get(type_enum, null)

static func get_type_for(number: int) -> ElementalType:
	return TypeByNumber.get(number, null)

static func get_type_string(number: int) -> String:
	return TypeStringByNumber.get(number, null)
