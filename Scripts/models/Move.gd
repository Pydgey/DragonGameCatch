extends Resource
class_name Move

@export var id: int
@export var name: String
@export var type: ElementalType
@export var category: CategoryType
@export var damage: int
@export var accuracy: int
@export var range: int
@export var contact_hit: bool
@export var priority: int
@export var critical_chance: int
@export var pp: int
@export var desc: String
	
func createByObj(obj: Dictionary):
	id = obj["id"]
	name = obj["name"]
	type = TypeByNumber.get(int(obj["type"]))
	category = CategoryTypeByNumber.get(int(obj["category"]))
	damage = obj["damage"]
	accuracy = obj["accuracy"]
	range = obj["range"]
	contact_hit = obj["contact_hit"]
	priority = obj["priority"]
	critical_chance = obj["critical_chance"]
	pp = obj["pp"]
	desc = obj["description"]
	return
	

enum CategoryType {
	MAGIC,
	FISIC,
	STATUS
}

static var CategoryTypeByNumber := {
	1: CategoryType.MAGIC,
	2: CategoryType.FISIC,
	3: CategoryType.STATUS,
}
	
static var CategoryTypeStringByNumber := {
	1: "Magico",
	2: "Físico",
	3: "Efeito",
}
enum ElementalType {
	FIRE,
	WATER,
	GRASS,
	GROUND,
	ELECTRIC,
	WIND,
	DARK,
	PSICHIC,
	NORMAL
}
static var TypeByNumber := {
	1: ElementalType.FIRE,
	2: ElementalType.WATER,
	3: ElementalType.GRASS,
	4: ElementalType.GROUND,
	5: ElementalType.ELECTRIC,
	6: ElementalType.WIND,
	7: ElementalType.DARK,
	8: ElementalType.PSICHIC,
	9: ElementalType.NORMAL
}
static var TypeStringByNumber := {
	1: "Fogo",
	2: "Agua",
	3: "Grama",
	4: "Terra",
	5: "Eletrico",
	6: "Vento",
	7: "Escuridão",
	8: "Mentalista",
	9: "Normal"
}
