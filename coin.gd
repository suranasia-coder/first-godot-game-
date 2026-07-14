extends Area2D
@onready var game_manager =%"Game manager"
@onready var animation_player= $AnimationPlayer

# Called when the node enters the scene tree for the first time.



func _on_body_entered(body: Node2D) -> void:
	game_manager.add_point()
	animation_player.play('Pickup')
	
