extends CharacterBody2D

signal murio
var esta_muerto := false

@export var velocidad = 300.0
@export var gravedad = 700.0
@export var fuerza_salto_base= -800.0
@export var margen = 50.0

@onready var mitad_alto = get_viewport_rect().size.y/2
@onready var ancho_pantalla = get_viewport_rect().size.x
@onready var ancho_sprite = $Sprite2D.texture.get_width() * $Sprite2D.scale.x
@onready var mitad_sprite = ancho_sprite/2


func _physics_process(delta: float) -> void:
	
	mover()
	caer(delta)
	pasar_pantalla()
	move_and_slide()
	morir()

func mover():
	var direccion = Input.get_axis("izq","der")
	velocity.x = direccion * velocidad

func caer(delta: float):
	var fuerza = fuerza_salto_base
	if not is_on_floor():
		velocity.y += gravedad * delta
	else:
		var choque = get_last_slide_collision()
		if choque:
			var suelo = choque.get_collider()
			if "fuerza_rebote" in suelo:
				fuerza = suelo.fuerza_rebote
			if suelo.has_method("al_tocar"):
				var mortal: bool = suelo.al_tocar()
				if mortal:
					matar()
				else: 
					$salto.play()
		
		velocity.y = fuerza

func pasar_pantalla():
	if position.x > ancho_pantalla + mitad_sprite:
		position.x = -mitad_sprite
	elif position.x < 0 - mitad_sprite:
		position.x = ancho_pantalla + mitad_sprite


func morir():
	var cam = get_viewport().get_camera_2d()
	var borde = cam.global_position.y + mitad_alto + margen
	if global_position.y > borde:
		matar()

func matar():
	if esta_muerto:
		return
	esta_muerto = true
	murio.emit()
