extends Node2D

##Plataformas
@export var normal: PackedScene
@export var esponja: PackedScene
@export var rota: PackedScene
@export var danino: PackedScene

@export var camara: Camera2D
@export var separacion = 200.0
@export var margen = 100.0

@onready var ancho_pantalla: float = get_viewport_rect().size.x
@onready var alto_pantalla: float = get_viewport_rect().size.y

var ultima_plat: PackedScene

var ultima_y: float
var mitad_plataforma:float = 70.0
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	ultima_y = alto_pantalla
	crear_plataforma(Vector2(ancho_pantalla/2, ultima_y), true)

func crear_plataforma(posicion: Vector2, es_normal: bool):
	var plat = normal if es_normal else seleccionar_plat()

	if ultima_plat == danino:
		plat = normal

	ultima_plat = plat
	var escena = plat.instantiate()
	escena.position = posicion
	add_child(escena)

func _process(_delta: float) -> void:
	var borde_superior = camara.position.y - alto_pantalla/2 - margen
	while ultima_y > borde_superior:
		var x = randf_range(mitad_plataforma, ancho_pantalla - mitad_plataforma)
		crear_plataforma(Vector2(x, ultima_y- separacion), false)
		ultima_y -= separacion

func seleccionar_plat() -> PackedScene:
	var escenas = [normal, esponja, rota, danino]
	var pesos = [55.0, 15.0, 15.0, 15.0]
	return escenas[rng.rand_weighted(pesos)]
