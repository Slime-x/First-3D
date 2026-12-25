extends CharacterBody3D

# JUMP TAKEN FROM A YT VIDEO: 
@export var jump_height : float = 2.25
@export var jump_time_to_peak : float = 0.4
@export var jump_time_to_decent : float = 0.3

@onready var jump_velocity :float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var jump_gravity:float = ((-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)) * -1.0   
@onready var fall_gravity :float = ((-2.0 * jump_height) / (jump_time_to_decent * jump_time_to_decent)) * -1.0
##### TILL HERE 

@export var base_speed := 6.0
@export var run_speed := 10.0

@onready var camera: Node3D = $CameraControl/Camera3D

var movement_input := Vector2.ZERO

func _physics_process(delta: float) -> void:
	#velocity = Vector3(movement_input.x,0,movement_input.y) * base_speed
	
	move_logic(delta)
	jump_logic(delta)
	
	if position.y < -20:
		death_logic()
	
	
	move_and_slide()
	
	
func move_logic(delta):
	movement_input = Input.get_vector("left","right","forward","backward").rotated(-camera.global_rotation.y)
	var vel_2d = Vector2(velocity.x, velocity.z)
	
	var speed = run_speed if Input.is_action_pressed("Sprint") else base_speed
	
	if movement_input != Vector2.ZERO:
		velocity.x = movement_input.x * speed
		velocity.z = movement_input.y * speed
	else:
		vel_2d = vel_2d.move_toward(Vector2.ZERO, base_speed * 14.0 * delta)
		velocity.x = vel_2d.x
		velocity.z = vel_2d.y
func jump_logic(delta):
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = -jump_velocity
	var gravity = jump_gravity if velocity.y > 0.0 else fall_gravity
	velocity.y -= gravity * delta
func death_logic():
	velocity = Vector3.ZERO
	position = Vector3(0,2,0)
