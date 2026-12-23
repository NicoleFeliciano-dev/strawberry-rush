extends Area2D
@onready var sprite = $AnimatedSprite2D

func _ready() -> void:
	sprite.play("default")

func comer_morango():
	sprite.play("comido")
	MorangoAudio.play()
	await sprite.animation_finished
	queue_free()
	
