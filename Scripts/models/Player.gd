extends CharacterBody2D
class_name Player

@export_category("Variables")
@export var _move_speed: float = 256.0
var idle: bool = true
var lastDir = 20

enum directionType{
	UP = 10,
	DOWN = 20,
	LEFT = 30,
	RIGHT = 40
}
	
func _physics_process(delta: float) -> void:
	if(GameManager.current_state != GameManager.GameState.EXPLORATION):
		$anim.play("idle_down")
		return	
	_move()
	
func _move() -> void:
			
	var direction: Vector2	= Input.get_vector(
		"move_left", "move_right", "move_up", "move_down"
	)
	_animationController(direction)
	

		
	self.velocity = direction * _move_speed
	move_and_slide()
	
	
func _animationController(dir: Vector2) -> void:
	var anim = ""
	
	if dir == Vector2.ZERO:
		idle = true
	else:
		idle = false

		# Atualiza a última direção pressionada
		if dir.x > 0:
			lastDir = directionType.RIGHT
		elif dir.x < 0:
			lastDir = directionType.LEFT
		elif dir.y > 0:
			lastDir = directionType.DOWN
		elif dir.y < 0:
			lastDir = directionType.UP

	# Define a animação com base no estado e na última direção
	match lastDir:
		directionType.UP:
			anim = "idle_up" if idle else "run_up"
		directionType.DOWN:
			anim = "idle_down" if idle else "run_down"
		directionType.LEFT:
			anim = "idle_left" if idle else "run_left"
		directionType.RIGHT:
			anim = "idle_right" if idle else "run_right"


	$anim.play(anim)
