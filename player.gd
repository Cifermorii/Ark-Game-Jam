extends Node

# Base stats
var attack: int = 5
var lifesteal: float = 0.0
var tags: Array = []

# Methods RewardManager will call

func add_attack(amount: int) -> void:
	attack += amount
	print("Attack increased by %d → %d" % [amount, attack])

func add_tag(t: String) -> void:
	if not tags.has(t):
		tags.append(t)
		print("Added tag: %s" % t)

func set_lifesteal_percent(p: float) -> void:
	lifesteal = p
	print("Lifesteal set to %s (fractional)" % str(p))

func start_shield_timer(interval: float, duration: float) -> void:
	# Remove old timer if exists
	var old = get_node_or_null("ShieldTimer")
	if old:
		old.queue_free()

	var t = Timer.new()
	t.name = "ShieldTimer"
	t.wait_time = interval
	t.one_shot = false
	add_child(t)
	t.start()
	t.timeout.connect(Callable(self, "_on_shield_timer_timeout"), [duration])

func _on_shield_timer_timeout(duration: float) -> void:
	enable_shield(duration)

func enable_shield(duration: float) -> void:
	print("Shield activated for %s seconds" % str(duration))
	var end_t = Timer.new()
	end_t.wait_time = duration
	end_t.one_shot = true
	add_child(end_t)
	end_t.start()
	end_t.timeout.connect(Callable(self, "_on_shield_end"))

func _on_shield_end() -> void:
	print("Shield ended")
