extends Control

@onready var transicao = $TransitionRect

func _ready() -> void:
	AudioGlobal.stop()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed('ui_accept'):
		MorangoAudio.play()
		call_deferred('mudar_fase')
		
func mudar_fase():
	AudioGlobal.play()
	transicao.mudar_cena("res://scenes/game.tscn")
