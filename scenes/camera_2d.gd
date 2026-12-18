extends Camera2D

@export var jugador : CharacterBody2D

@onready var mitad_eje_x = get_viewport_rect().size.x/2

func _process(_delta: float) -> void:
	var alto_jugador = jugador.position.y
	position.x = mitad_eje_x
	if position.y > alto_jugador:
		position.y = alto_jugador
