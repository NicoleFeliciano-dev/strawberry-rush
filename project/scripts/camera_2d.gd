extends Camera2D
var alvo = null

func _ready() -> void:
	var player = get_tree().get_first_node_in_group('player')
	if player:
		alvo = player
		
func _physics_process(_delta: float) -> void:
	if alvo:
		global_position = alvo.global_position
