class_name PrototypeSprite
extends MeshInstance3D
## Flat drawn character in the 3D scene, with three ways to draw its cut-out edge.

enum Method { SCISSOR, HASH, PREPASS }

const SHADERS: Dictionary[Method, String] = {
	Method.SCISSOR: "res://shaders/prototype/sprite_scissor.gdshader",
	Method.HASH: "res://shaders/prototype/sprite_hash.gdshader",
	Method.PREPASS: "res://shaders/prototype/sprite_prepass.gdshader",
}

@export var texture: Texture2D
@export var height := 4.3
## Grid of a sprite sheet. A single drawing is 1 by 1.
@export var columns := 1
@export var rows := 1
## Makes the upright card taller, to cancel the squeeze caused by looking down at it.
@export var stretch := 1.0
## Empty share of the picture below the feet.
@export var foot_padding := 0.0
@export var flipped := false:
	set(value):
		flipped = value
		scale.x = -1.0 if flipped else 1.0

var _material := ShaderMaterial.new()


func _ready() -> void:
	var quad := QuadMesh.new()
	var cell := cell_size()
	quad.size = Vector2(height * cell.x / cell.y, height * stretch)
	quad.center_offset = Vector3(0.0, height * stretch * (0.5 - foot_padding), 0.0)
	mesh = quad
	_material.set_shader_parameter("tex", texture)
	material_override = _material
	set_method(Method.SCISSOR)
	show_cell(Vector2i.ZERO)


func set_method(method: Method) -> void:
	_material.shader = load(SHADERS[method])


## One frame of the sheet, in pixels.
func cell_size() -> Vector2i:
	return Vector2i(texture.get_width() / columns, texture.get_height() / rows)


func show_cell(cell: Vector2i) -> void:
	var size := Vector2(1.0 / columns, 1.0 / rows)
	_material.set_shader_parameter("region", Vector4(cell.x * size.x, cell.y * size.y, size.x, size.y))


func set_tint(tint: Color) -> void:
	_material.set_shader_parameter("tint", tint)
