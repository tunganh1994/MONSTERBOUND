class_name UiStyle
extends RefCounted
## Plain temporary look of the menus: cream panels, thick dark outline, large touch targets.

const INK := Color("#2a1a1e")
const PAPER := Color("#fff6e3")
const ACCENT := Color("#ff8c24")
const TEAL := Color("#1f8f86")
const TYPE_COLORS: Dictionary[String, Color] = {
	"neutral": Color("#e2c98a"), "flame": Color("#ff8c24"), "aqua": Color("#3aa9ee"),
	"stone": Color("#8f86c9"), "wind": Color("#63c9b4"),
}
## Smallest height of anything that can be pressed, at a screen height of 720.
const TOUCH_HEIGHT := 62.0


static func box(fill: Color, radius := 16, border := 4, margin := 14) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = INK
	style.set_border_width_all(border)
	style.set_corner_radius_all(radius)
	style.set_content_margin_all(margin)
	return style


static func theme() -> Theme:
	var theme := Theme.new()
	theme.default_font_size = 24
	theme.set_color("font_color", "Label", INK)
	theme.set_stylebox("panel", "PanelContainer", box(PAPER))
	theme.set_stylebox("normal", "Button", box(PAPER))
	theme.set_stylebox("hover", "Button", box(PAPER.lerp(ACCENT, 0.25)))
	theme.set_stylebox("pressed", "Button", box(ACCENT))
	theme.set_stylebox("disabled", "Button", box(PAPER.darkened(0.25)))
	var focus := box(Color.TRANSPARENT)
	focus.border_color = ACCENT
	focus.set_border_width_all(5)
	theme.set_stylebox("focus", "Button", focus)
	for state: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]:
		theme.set_color(state, "Button", INK)
	theme.set_color("font_disabled_color", "Button", Color(INK, 0.55))
	theme.set_stylebox("background", "ProgressBar", box(Color("#5b4a4c"), 9, 3, 0))
	return theme


static func button(text: String, action: Callable, width := 170.0) -> Button:
	var made := Button.new()
	made.text = text
	made.custom_minimum_size = Vector2(width, TOUCH_HEIGHT)
	made.pressed.connect(action)
	return made


static func label(text: String, size := 24) -> Label:
	var made := Label.new()
	made.text = text
	made.add_theme_font_size_override("font_size", size)
	return made


static func hp_bar(hp: int, max_hp: int) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.max_value = max_hp
	bar.step = 0.01
	bar.show_percentage = false
	bar.custom_minimum_size = Vector2(230.0, 22.0)
	bar.value_changed.connect(func(_value: float) -> void: _color_bar(bar))
	bar.value = hp
	_color_bar(bar)
	return bar


static func _color_bar(bar: ProgressBar) -> void:
	var share := bar.value / bar.max_value
	var color := Color("#5fc43a") if share > 0.5 else (Color("#ffc22e") if share > 0.2 else Color("#ee4b3a"))
	bar.add_theme_stylebox_override("fill", box(color, 9, 3, 0))
