extends StaticBody2D

@export var fuerza_rebote:float = -830

enum Tipo {NORMAL, ROTA, DANINO}

@export var tipo_plat:Tipo = Tipo.NORMAL


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	var cam = get_viewport().get_camera_2d()
	if global_position.y > cam.position.y :
		queue_free()

func al_tocar() -> bool:
	match tipo_plat:
		Tipo.ROTA:
			$CollisionShape2D.set_deferred("disabled", true)
			queue_free()
			return false
		Tipo.DANINO:
			return true
		_:
			return false
