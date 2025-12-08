extends Control

@export var card_scene: PackedScene

var rarity_data := {
	"Common":    {"chance": 66.67, "effect_text": "+2 ATK", "effect_type":"add_attack", "value":2},
	"Uncommon":  {"chance": 20.00, "effect_text": "Shield every 15s (3s)", "effect_type":"shield", "interval":15.0, "duration":3.0},
	"Rare":      {"chance": 10.00, "effect_text": "2% Lifesteal", "effect_type":"lifesteal_percent", "value":0.02},
	"Epic":      {"chance": 3.00,  "effect_text": "+7 ATK (Fire)", "effect_type":"add_attack", "value":7, "tag":"fire"},
	"Legendary": {"chance": 0.20, "effect_text": "+10 ATK + Unique", "effect_type":"add_attack", "value":10},
	"Mythic":    {"chance": 0.13, "effect_text": "+12 ATK + Unique", "effect_type":"add_attack", "value":12}
}

var rng := RandomNumberGenerator.new()
@onready var card_container := $CardContainer
var current_player = null

func _ready() -> void:
	rng.randomize()
	visible = false

func show_rewards(player) -> void:
	current_player = player
	_clear_cards()
	_spawn_cards(3)
	visible = true

func _clear_cards() -> void:
	for c in card_container.get_children():
		c.queue_free()

func _spawn_cards(count: int) -> void:
	for i in count:
		var rarity_name = _pick_random_rarity()
		var info = rarity_data[rarity_name]
		var card = card_scene.instantiate()
		card.setup_card(rarity_name, info.effect_text)
		card.connect("chosen", Callable(self, "_on_card_chosen"))
		card_container.add_child(card)

func _pick_random_rarity() -> String:
	var total := 0.0
	for rarity_name in rarity_data.keys():
		total += rarity_data[name].chance
	var r := rng.randf() * total
	var cum := 0.0
	for rarity_name in rarity_data.keys():
		cum += rarity_data[name].chance
		if r <= cum:
			return name
	return "Common"

func _on_card_chosen(card: Control) -> void:
	var chosen_name = card.get_node("TitleLabel").text
	var info = rarity_data.get(chosen_name)
	if info:
		apply_effect_to_player(current_player, info)
	# remove other cards
	for c in card_container.get_children():
		if c != card:
			c.queue_free()
	await get_tree().create_timer(0.5).timeout
	visible = false

func apply_effect_to_player(player, info: Dictionary) -> void:
	if player == null:
		push_error("RewardManager: player is null when applying effect")
		return
	var t = info.effect_type
	if t == "add_attack":
		player.add_attack(info.value)
		if info.has("tag"):
			player.add_tag(info.tag)
	elif t == "shield":
		player.start_shield_timer(info.interval, info.duration)
	elif t == "lifesteal_percent":
		player.set_lifesteal_percent(info.value)
	else:
		push_warning("Unknown effect type: %s" % t)
