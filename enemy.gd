
extends CharacterBody3D

@export var speed = 2.0
var player: Node3D

func _ready():
    player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
    if player:
        var direction = player.global_position - global_position
        direction.y = 0

        if direction.length() > 1.5:
            velocity.x = direction.normalized().x * speed
            velocity.z = direction.normalized().z * speed
            look_at(player.global_position, Vector3.UP)
        else:
            velocity.x = 0
            velocity.z = 0

        move_and_slide()
