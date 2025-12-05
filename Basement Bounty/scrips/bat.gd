extends CharacterBody2D
#makes the bat universal, you can choose how the bat will go
enum Axis { HORIZONTAL, VERTICAL }

#basic variables
@export var movement_axis: Axis = Axis.HORIZONTAL
@export var SPEED = 100.0
@export var patrol_distance = 150.0
@export var knockback_force = 450.0
@export var patrol_height = 0.0
var diraction = 1.0
var start_x = 0.0
var start_y = 0.0

# sets the starting position and way
func _ready() -> void:
	start_x = global_position.x
	start_y = global_position.y
	if $AnimatedSprite2D:
		$AnimatedSprite2D.flip_h = (diraction == -1.0)

#the moving mechanic of the bat
func _physics_process(delta: float) -> void:
	if movement_axis == Axis.HORIZONTAL:
		velocity.x = SPEED * diraction
		velocity.y = 0.0
		
		var current_distance = global_position.x - start_x
		
		if diraction == 1.0 and current_distance >= patrol_distance:
			diraction = -1.0
			$AnimatedSprite2D.flip_h = true
		elif diraction == -1.0 and current_distance <= -patrol_distance:
			diraction = 1.0
			$AnimatedSprite2D.flip_h = false
			
		#makes sure the bat does not move from its path when affected by the push
		global_position.y = start_y
		
	elif movement_axis == Axis.VERTICAL:
		velocity.y = SPEED * diraction
		velocity.x = 0.0
		
		var current_distance = global_position.y - start_y
		
		if diraction == 1.0 and current_distance >= patrol_distance:
			diraction = -1.0
		elif diraction == -1.0 and current_distance <= -patrol_distance:
			diraction = 1.0

		global_position.x = start_x

	move_and_slide() 
	
	if get_slide_collision_count() > 0:
		for i in range(get_slide_collision_count()):
			var collision = get_slide_collision(i)
			
			if collision.get_collider() and collision.get_collider().is_in_group("player"):
				handle_player_knockback(collision.get_collider(), collision.get_normal())

# function to handle the knockback the player recieves when touching the bat
func handle_player_knockback(player, normal):
	var push_vector = -normal.normalized()
	if player.has_method("apply_external_force"):
		player.apply_external_force(push_vector * knockback_force)
	velocity.x = SPEED * diraction
	velocity.y = 0.0
