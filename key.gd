
extends Area3D

signal key_collected

var collected = false

func collect_key():
    if collected:
        return

    collected = true
    key_collected.emit()
    queue_free()
