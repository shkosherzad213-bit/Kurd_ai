
extends Node

signal health_changed(value)

var health = 100

func take_damage(amount):
    health = max(health - amount, 0)
    health_changed.emit(health)

func heal(amount):
    health = min(health + amount, 100)
    health_changed.emit(health)

func is_alive():
    return health > 0
