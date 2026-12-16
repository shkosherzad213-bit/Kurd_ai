
extends Node3D

@export var scare_distance = 5.0
var player: Node3D

func _ready():
    player = get_tree().get_first_node_in_group("player")

func _process(_delta):
    if player:
        var distance = global_position.distance_to(
            player.global_position
        )

        if distance < scare_distance:
            print("SOMETHING IS WATCHING YOU...")
