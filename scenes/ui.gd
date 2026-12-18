extends CanvasLayer

const RUTA = "user://score.cfg"
var record:int = 0

@export var jugador: CharacterBody2D
@export var factor = 11.0

@onready var lbl_puntaje: Label = $Label
@onready var lbl_game_over: Label = $game_over
@onready var btn_reiniciar: Button = $Button
@onready var lbl_record: Label = $record
@onready var color_fondo: ColorRect = $color_fondo

var y_inicial: float
var mejor_y: float
var puntos:int = 0

func _ready() -> void:
	
	y_inicial = jugador.global_position.y
	mejor_y = y_inicial
	
	lbl_puntaje.text = "Puntos: %d" % puntos
	
	lbl_game_over.visible = false
	btn_reiniciar.visible = false
	color_fondo.visible = false
	
	var config = ConfigFile.new()
	config.load(RUTA)
	record = config.get_value("puntos", "record", 0)
	
	lbl_record.text = "Record: %d" % record

func _process(_delta: float) -> void:
	var y_actual = jugador.global_position.y
	if y_actual < mejor_y:
		mejor_y = y_actual
		puntos = int((y_inicial - mejor_y)/ factor)
		lbl_puntaje.text = "Puntos: %d" % puntos


func _on_player_murio() -> void:
	lbl_game_over.text = "Game Over\nPuntos: %d" % puntos
	
	if puntos > record:
		lbl_game_over.text += "\n¡Nuevo Record!"
		lbl_record.text = "Record: %d" % puntos
		guardar_record(puntos)
	
	lbl_game_over.visible = true
	btn_reiniciar.visible = true
	color_fondo.visible = true
	$lose.play()
	get_tree().paused = true


func _on_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func guardar_record(nuevo: int):
	record = nuevo
	var config = ConfigFile.new()
	config.set_value("puntos", "record", record)
	config.save(RUTA)
	
