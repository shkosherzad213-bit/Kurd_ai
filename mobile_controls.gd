
extends CanvasLayer

func _ready():
    print("Mobile controls ready")

func move_player(direction: Vector2):
    return direction.normalized()

func jump_player():
    Input.action_press("ui_accept")
    await get_tree().create_timer(0.1).timeout
    Input.action_release("ui_accept")

func interact():
    print("Interact button pressed")
