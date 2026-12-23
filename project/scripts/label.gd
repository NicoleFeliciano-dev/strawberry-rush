extends Label
var pontos_atual = 0
var tempo_atual = 0

@onready var timer = $"../../Timer"
@onready var transicao = $"../TransitionRect"

var BREAK = 0.5
var intervalo = BREAK
var ativo = false

func _ready() -> void:
	Pontos.pontos_mudou.connect(_alterar_pontos)
	Pontos.tempo_mudou.connect(_alterar_tempo)
	
	Pontos.ganhou.connect(_trocar_tela)
	Pontos.perdeu.connect(_tela_final)

func _alterar_pontos(pontos):
	pontos_atual = pontos
	
func _alterar_tempo(tempo):
	tempo_atual = tempo
	
func _trocar_tela():
	transicao.mudar_cena("res://scenes/tela_final.tscn")
	
func _tela_final():
	ativo = true
	
func _physics_process(_delta: float) -> void:
	text = "Pontos: "+str(pontos_atual)+"\nTempo: "+str(tempo_atual)
	
	if ativo:
		intervalo -= _delta
		
		if intervalo <= 0:
			ativo = false
			intervalo = BREAK
			
			transicao.mudar_cena("res://scenes/tela_derrota.tscn")
			
