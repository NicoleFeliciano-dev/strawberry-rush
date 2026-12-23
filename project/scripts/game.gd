extends Node2D

const MOEDA := preload("res://scenes/moeda.tscn")

@export var quantidade = 30
@export var margem = 20.0
@export var distancia_minima = 70.0 

var tempo = 30
var posicoes: = []

func _ready() -> void:
	Pontos.pontos = 0
	
	var tamanho_tela = get_viewport_rect().size
	var dist_min_quadrada = distancia_minima * distancia_minima
	
	for i in quantidade:
		var pos = sortear_posicao(tamanho_tela, dist_min_quadrada)
		
		if pos == Vector2.INF:
			print('Sem espaço!')
			break
			
		var clone = MOEDA.instantiate()
		clone.position = pos
		
		add_child(clone)
		posicoes.append(pos)

func sortear_posicao(tamanho_tela, dist_min_quadrada):
	var max_tentativas = 1000
	
	for tentativa in max_tentativas:
		var posicao_sorteada := Vector2(
			randi_range(margem, tamanho_tela.x - margem),
			randi_range(margem, tamanho_tela.y - margem)
		)
		
		var valida = true
		for pos in posicoes:
			if posicao_sorteada.distance_squared_to(pos) < dist_min_quadrada:
				valida = false
				break
				
		if valida:
			return posicao_sorteada
			
	return Vector2.INF

func _physics_process(delta: float) -> void:
	tempo -= delta
	Pontos.atualizar_tempo(tempo)
