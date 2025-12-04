extends Area2D

@onready var game_manager: Node = %game_manager

#controls the coins (deleting coins from scene and asking to add to the score)
func _on_body_entered(_body: Node2D) -> void:
	game_manager.add_score()
	queue_free()
