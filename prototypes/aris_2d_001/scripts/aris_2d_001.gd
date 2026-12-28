extends Node3D
## Entry scene of the ARIS-2D-001 experiment. Keys: arrows or WASD walk, C changes the camera size.

@onready var aris: Aris2dCharacter = $Aris
@onready var camera: Aris2dCamera = $Camera3D
@onready var _hint: Label = $Hud/Hint


func _ready() -> void:
	get_viewport().msaa_3d = Viewport.MSAA_4X
	aris.position = Aris2dCamera.point_at(843.0 / 1672.0, 640.0 / 941.0)
	camera.show_view(Aris2dCamera.View.SPEC)


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo() and (event as InputEventKey).physical_keycode == KEY_C:
		toggle_view()


func _process(_delta: float) -> void:
	if aris.animation.walking and _hint.modulate.a > 0.0:
		_hint.modulate.a = move_toward(_hint.modulate.a, 0.0, 0.02)


func toggle_view() -> void:
	var next := (
		Aris2dCamera.View.REFERENCE if camera.view == Aris2dCamera.View.SPEC
		else Aris2dCamera.View.SPEC
	)
	camera.show_view(next, aris.position)
