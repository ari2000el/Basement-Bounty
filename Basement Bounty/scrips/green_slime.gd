extends Node2D

const speed=60

var diraction=1
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# controles how the slime moves
func _process(delta: float) -> void:
	if ray_cast_right.is_colliding():
		diraction=-1
		animated_sprite.flip_h=true
	if ray_cast_left.is_colliding():
		diraction=1
		animated_sprite.flip_h=false
	position.x += diraction * speed * delta
