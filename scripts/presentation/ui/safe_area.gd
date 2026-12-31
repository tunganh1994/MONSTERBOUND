class_name SafeArea
extends MarginContainer
## Full-screen container that keeps its content away from notches and rounded corners.

const EDGE := 18.0


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	get_viewport().size_changed.connect(_update)
	_update()


func _update() -> void:
	var window := Vector2(get_window().size)
	if window.x <= 0.0 or window.y <= 0.0:
		return
	var safe := Rect2(Vector2.ZERO, window)
	# On a desktop the safe area describes the screen, not the window.
	if OS.has_feature("mobile"):
		safe = Rect2(DisplayServer.get_display_safe_area())
	var unit := get_viewport_rect().size / window
	add_theme_constant_override("margin_left", int(EDGE + safe.position.x * unit.x))
	add_theme_constant_override("margin_top", int(EDGE + safe.position.y * unit.y))
	add_theme_constant_override("margin_right", int(EDGE + (window.x - safe.end.x) * unit.x))
	add_theme_constant_override("margin_bottom", int(EDGE + (window.y - safe.end.y) * unit.y))
