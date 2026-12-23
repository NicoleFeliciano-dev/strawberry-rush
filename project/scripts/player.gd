extends CharacterBody2D

const SPEED = 300.0
@onready var sprite = $AnimatedSprite2D

enum STATUS{
	NORMAL,
	CORRENDO,
	COMENDO,
	MEDO
}
var estado

func _ready() -> void:
	Pontos.perdeu.connect(go_to_assustado)
	go_to_default()
	
func go_to_default():
	estado = STATUS.NORMAL
	sprite.play("default")
	
func go_to_correndo():
	estado = STATUS.CORRENDO
	sprite.play("correndo")
	
func go_to_comento():
	estado = STATUS.COMENDO
	sprite.play("comendo")
	
	await sprite.animation_finished
	go_to_default()
	
func go_to_assustado():
	estado = STATUS.MEDO
	sprite.play("tempo_acabou")
	
func _physics_process(_delta: float) -> void:
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	
	match estado:
		STATUS.NORMAL:
			if direction_x or direction_y:
				go_to_correndo()
		STATUS.CORRENDO:
			if not direction_x and not direction_y:
				go_to_default()
		STATUS.MEDO:
			direction_x = 0
			direction_y = 0
	
	if direction_x:
		velocity.x = direction_x * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if direction_y:
		velocity.y = direction_y * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group('moeda'):
		call_deferred('excluir_moeda',area)
		
func excluir_moeda(area):
	area.comer_morango()
	go_to_comento()
	Pontos.adicionar_pontos()
	
