extends Node

@export var max_health: float = 100.0

var current_health: float

signal health_changed(new_health)
signal player_died

func _ready():
    current_health = max_health
    health_changed.emit(current_health)

func take_damage(amount: float):
    if amount <= 0.0 or current_health <= 0.0:
        return

    current_health = maxf(current_health - amount, 0.0)
    health_changed.emit(current_health)

    if current_health <= 0.0:
        player_died.emit()

func heal(amount: float):
    if amount <= 0.0 or current_health <= 0.0:
        return

    current_health = minf(current_health + amount, max_health)
    health_changed.emit(current_health)
