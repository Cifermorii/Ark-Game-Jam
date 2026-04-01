extends CanvasLayer

@onready var panel = $Panel
@onready var card1 = $Panel/Card1
@onready var card2 = $Panel/Card2
@onready var card3 = $Panel/Card3

var player

func _ready():
	panel.visible = false
	player = get_tree().get_first_node_in_group("player")
	
	card1.pressed.connect(_on_card1_pressed)
	card2.pressed.connect(_on_card2_pressed)
	card3.pressed.connect(_on_card3_pressed)

func show_cards():
	panel.visible = true

func _on_card1_pressed():
	player.apply_buff("damage")
	close_cards()

func _on_card2_pressed():
	player.apply_buff("speed")
	close_cards()

func _on_card3_pressed():
	player.apply_buff("hp")
	close_cards()

func close_cards():
	panel.visible = false
