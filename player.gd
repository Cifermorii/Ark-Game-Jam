extends CharacterBody2D

const speed = 100
var current_direction = "none"

func _ready():
	$AnimatedSprite2D.play("front_idle")
	print("PLAYER SCRIPT RUNNING ✅")
	

func _physics_process(delta):
	player_movement(delta)

func player_movement(delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	if direction != Vector2.ZERO:
		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				current_direction = "right"
			else:
				current_direction = "left"
		else:
			if direction.y > 0:
				current_direction = "down"
			else:
				current_direction = "up"
		
		play_anim(1)
		velocity = direction.normalized() * speed
	else:
		play_anim(0)
		velocity = Vector2.ZERO

	move_and_slide()
	
func play_anim(movement):
	var dir = current_direction
	var anim = $AnimatedSprite2D
	
	if dir == "right":
		anim.flip_h = false
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			anim.play("side_idle")
	if dir == "left":
		anim.flip_h = true
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			anim.play("side_idle")
	if dir == "down":
		anim.flip_h = true
		if movement == 1:
			anim.play("front_walk")
		elif movement == 0:
			anim.play("front_idle")
	if dir == "up":
		anim.flip_h = true
		if movement == 1:
			anim.play("back_walk")
		elif movement == 0:
			anim.play("back_idle")
			
