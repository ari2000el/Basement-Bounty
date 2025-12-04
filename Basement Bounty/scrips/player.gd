extends CharacterBody2D

#knockback variebles
const KNOCKBACK_TIME = 0.25 
var knockback_timer = 0.0
#player variables
const SPEED = 100.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var camera_2d: Camera2D = $Camera2D


var is_dead: bool = false
# runs the death animation
func die() -> void:
	if is_dead:
		return
	is_dead = true
	
	velocity=Vector2.ZERO
	set_physics_process(false)
	animated_sprite.play("death")
	await animated_sprite.animation_finished
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	if knockback_timer > 0:
		knockback_timer -= delta
		move_and_slide()
		if is_on_floor():
			velocity.x = lerp(velocity.x, 0.0 , delta * 5)
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	#gets indication to where to move direction=(1,0,-1)
	var direction := Input.get_axis("move_left", "move_right")
	
	#changes to where the character is facing
	if direction > 0:
		animated_sprite.flip_h=false
	elif direction < 0:
		animated_sprite.flip_h=true
		
	#playing animation
	if is_on_floor():
		if direction==0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	#make the character move
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func apply_external_force(force_vector):
	velocity = force_vector
	knockback_timer = KNOCKBACK_TIME
