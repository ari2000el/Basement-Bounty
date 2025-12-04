extends Area2D

@onready var timer=$Timer

#displaying death massage and sending a signal to the player to run the death animation
func _on_body_entered(body: Node2D) -> void:
	print("you died!")
	Engine.time_scale=0.5
	var candidate := body
	while candidate and not candidate.has_method("die"):
		candidate = candidate.get_parent()
	
	if candidate:
		candidate.die()
	

#makes the cherecter respown and returnes time to normal
func _on_timer_timeout() -> void:
	Engine.time_scale=1
	get_tree().reload_current_scene()
