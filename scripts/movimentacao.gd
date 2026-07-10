extends CharacterBody2D

const SPEED = 400.0
const DECELERATION = 400.0

# Pega a gravidade das configurações do projeto (Projeto > Configurações > Física)
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:

	var direction := Input.get_vector("mover_esquerda", "mover_direita", "mover_cima", "mover_baixo")
	
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, DECELERATION)
	
	var to_mouse := get_global_mouse_position() - global_position
	var angle := to_mouse.angle()
	
	var direction_index := wrapi(round(angle / (PI / 4)), 0, 8)
	
	move_and_slide()

	
