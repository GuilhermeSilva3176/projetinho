extends CharacterBody2D

const SPEED = 300.0
const DECELERATION = 300.0

# Pega a gravidade das configurações do projeto (Projeto > Configurações > Física)
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:

	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if direction:
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, DECELERATION)
		
	move_and_slide()
