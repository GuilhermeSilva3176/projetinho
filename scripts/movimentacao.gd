extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

# Pega a gravidade das configurações do projeto (Projeto > Configurações > Física)
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:

	# Movimento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
