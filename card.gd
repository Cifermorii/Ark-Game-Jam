extends Control

signal chosen(card: Control)

var rarity_name: String = ""
var effect_text: String = ""
var is_selected: bool = false

func setup_card(rarity: String, effect: String) -> void:
	rarity_name = rarity
	effect_text = effect
	$TitleLabel.text = rarity_name
	tooltip_text = effect_text    # <-- built-in Godot tooltip (no extra node)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and not is_selected:
		is_selected = true
		emit_signal("chosen", self)
