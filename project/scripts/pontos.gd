extends Node

signal pontos_mudou(novos_pontos: int)
signal tempo_mudou(novo_tempo:float)

signal perdeu
signal ganhou

var MAX = 30

var pontos: int = 0:
	set(valor):
		pontos = valor
		pontos_mudou.emit(pontos)
		
var tempo: int = 30:
	set(valor):
		tempo = valor
		tempo_mudou.emit(tempo)
		
func adicionar_pontos():
	pontos += 1
	
	if pontos >= MAX:
		ganhou.emit()
		
func atualizar_tempo(novo_tempo):
	tempo = novo_tempo
	
	if tempo <= 0:
		perdeu.emit()
		
