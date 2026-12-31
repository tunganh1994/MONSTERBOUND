extends Node3D
## Entry scene of the ARIS-2D-001 experiment. Keys: arrows or WASD walk.

@onready var aris: Aris2dCharacter = $Aris
@onready var _hint: Label = $Hud/Hint


func _ready() -> void:
	get_viewport().msaa_3d = Viewport.MSAA_4X
	aris.position = Aris2dCamera.point_at(843.0 / 1672.0, 630.0 / 941.0)


func _process(_delta: float) -> void:
	if aris.animation.walking and _hint.modulate.a > 0.0:
		_hint.modulate.a = move_toward(_hint.modulate.a, 0.0, 0.02)
