extends Area2D

var opened = false
var player_inside = false

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_inside = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false

func _process(_delta):
	if player_inside and not opened and Input.is_action_just_pressed("ui_accept"):
		opened = true
		open_chest()

func open_chest():
	opened = true
	$AnimatedSprite2D.play("chest open")
	print("Chest opened!")
	await $AnimatedSprite.animation_finished
	get_tree().get_first_node_in_group("card_ui").show_cards()
