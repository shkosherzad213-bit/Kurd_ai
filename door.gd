
extends StaticBody3D

var is_open = false

func open_door():
    if is_open:
        return

    is_open = true
    var tween = create_tween()
    tween.tween_property(
        self,
        "rotation_degrees:y",
        rotation_degrees.y - 90,
        0.5
    )

func close_door():
    if not is_open:
        return

    is_open = false
    var tween = create_tween()
    tween.tween_property(
        self,
        "rotation_degrees:y",
        rotation_degrees.y + 90,
        0.5
    )
