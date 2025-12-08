extends CharacterBody2D

const speed = 60
var player = null

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if player == null:
		return
	
	var direction = global_position.direction_to(player.global_position)
	
	var distance = global_position.distance_to(player.global_position)
	
	if distance > 20:
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()
	
