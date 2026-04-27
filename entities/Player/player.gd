extends Node2D

var direction: int = 0
var speed: int = 400
var player_half_width: int = 16

# Ensure this path is exactly where your bullet scene is saved
var bullet_scene = preload("res://entities/Bullets/bullet.tscn")

var shoot_time: float = 0.09
var shoot_counter: float = 0.0

func _ready() -> void:
	# Initialize the counter so you can shoot immediately on start
	shoot_counter = shoot_time

func _process(delta: float) -> void:
# Update the cooldown timer
	shoot_counter += delta
	
	# --- SHOOTING LOGIC ---
	if Input.is_action_just_pressed("shoot") and shoot_counter >= shoot_time:
		shoot_counter = 0
		var bullet_instance = bullet_scene.instantiate()
		
		# Use global_position to align the bullet with the ship in world-space
		bullet_instance.global_position = global_position
		# Offset the bullet so it appears at the front of the ship
		bullet_instance.global_position.y -= 30 
		
		# Access the Bullets container node
		var bullets_container = get_parent().get_node("Bullets")
		if bullets_container:
			bullets_container.add_child(bullet_instance)
		else:
			print("Error: Could not find 'Bullets' node!")

	# --- MOVEMENT LOGIC ---
	# Changed to 'is_action_pressed' so you can hold the key to move

	if position.y <0 :
		queue_free()
	if Input.is_action_pressed("move_Left"):
		direction = -1
	elif Input.is_action_pressed("move_Right"):
		direction = 1
	else:
		direction = 0
	
	# Apply movement with clamping to keep the player on screen
	# Screen width is 400 based on your code
	position.x = clamp(position.x + direction * speed * delta, player_half_width, 400 - player_half_width)
