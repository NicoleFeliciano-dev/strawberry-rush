extends ColorRect

@onready var rect: ColorRect = $"."

var duracao: float = 1
var ativado = true

func _ready() -> void:
	rect.visible = true
	
	var largura := get_viewport().get_visible_rect().size.x
	var tween_saida := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	tween_saida.tween_property(rect, "position:x", largura, duracao)
	
	await tween_saida.finished
	rect.visible = false
	ativado = false

func mudar_cena(caminho) -> void:
	if not ativado:
		ativado = true
		var largura := get_viewport().get_visible_rect().size.x
		
		rect.position.x = -largura
		rect.visible = true
		
		# Entra cobrindo a tela
		var tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
		tween.tween_property(rect, "position:x", 0.0, duracao)
		await tween.finished
		
		# Troca a cena enquanto está coberta
		get_tree().change_scene_to_file(caminho)
		
		
		
		
