extends Node2D

@onready var player_scene = preload("res://scenes/player.tscn")
@onready var spawn_point = $"Player Spawn"

func _ready():
	var player = player_scene.instantiate()
	player.global_position = spawn_point.global_position
	add_child(player)
