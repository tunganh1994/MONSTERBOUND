class_name ScreenWipe
extends CanvasLayer
## Slanted bars that close over the world when a battle starts and open again on the next screen.

const CLOSE_TIME := 0.38
const OPEN_TIME := 0.42
const CODE := "shader_type canvas_item;
uniform float cover = 0.0;
uniform float open = 0.0;
uniform vec4 ink : source_color;
uniform vec4 trim : source_color;
void fragment() {
	float along = fract((UV.x + UV.y * 0.35) * 5.0);
	float late = floor((UV.x + UV.y * 0.35) * 5.0) / 7.0;
	float done = clamp(cover * 1.7 - late * 0.7, 0.0, 1.0);
	float gone = clamp(open * 1.7 - late * 0.7, 0.0, 1.0);
	float edge = step(done - 0.12, along) * step(done, 0.999);
	COLOR = mix(ink, trim, edge);
	COLOR.a = step(along, done) * step(gone, along) * step(0.001, done);
}"

var _bars := ColorRect.new()
var _material := ShaderMaterial.new()


func _init() -> void:
	layer = 20
	var shader := Shader.new()
	shader.code = CODE
	_material.shader = shader
	_material.set_shader_parameter("ink", UiStyle.TEAL.darkened(0.55))
	_material.set_shader_parameter("trim", UiStyle.ACCENT)
	_bars.material = _material
	_bars.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_bars.hide()
	add_child(_bars)


func close() -> void:
	_set_open(0.0)
	_bars.show()
	var tween := create_tween()
	tween.tween_method(_set_cover, 0.0, 1.0, CLOSE_TIME)
	await tween.finished


## Starts covered, so it can also be used without close().
func open() -> void:
	_set_cover(1.0)
	_set_open(0.0)
	_bars.show()
	var tween := create_tween()
	tween.tween_interval(0.08)
	tween.tween_method(_set_open, 0.0, 1.0, OPEN_TIME)
	tween.tween_callback(_bars.hide)


func _set_cover(value: float) -> void:
	_material.set_shader_parameter("cover", value)


func _set_open(value: float) -> void:
	_material.set_shader_parameter("open", value)
