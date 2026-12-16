
extends Node3D

@onready var light = $SpotLight3D

func _ready():
    light.visible = true

func toggle_flashlight():
    light.visible = not light.visible
