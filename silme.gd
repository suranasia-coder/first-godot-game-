extends Node2D

const SPEED = 60.0 # Adjust this to make them walk faster or slower

var direction = 1

@onready var ray_cast_right = $"RayCast RIGHT"
@onready var ray_cast_left = $"RayCast LEFT"
@onready var sprite = $AnimatedSprite2D

func _process(delta):
	# 1. MOVEMENT
	position.x += direction * SPEED * delta

	# 2. LEDGE & WALL DETECTION
	# If moving right and about to fall off or hit a wall, turn left
	if direction == 1 and not ray_cast_right.is_colliding():
		direction = -1
		sprite.flip_h = true
	
	# If moving left and about to fall off or hit a wall, turn right
	elif direction == -1 and not ray_cast_left.is_colliding():
		direction = 1
		sprite.flip_h = false
