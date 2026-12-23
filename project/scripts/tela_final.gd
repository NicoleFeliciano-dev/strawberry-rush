extends Control
@onready var transicao = $TransitionRect
@onready var audio = $GanhouAudio

func _ready() -> void:
	AudioGlobal.stop()
	audio.play()
	

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		AudioGlobal.play()
		transicao.mudar_cena("res://scenes/tela_inicial.tscn")
