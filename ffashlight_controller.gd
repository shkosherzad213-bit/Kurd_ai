
extends Node3D

@onready var light = $SpotLight3D

func _ready():
    light.visible = true
    light.light_energy = 3.0
    light.spot_range = 18.0

func toggle_flashlight():
    light.visible = not light.visible
