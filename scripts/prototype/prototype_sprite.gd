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
## Empty share of the picture below the feet.
@export var foot_padding := 0.0
@export var flipped := false:
	set(value):
		flipped = value
		scale.x = -1.0 if flipped else 1.0

var _material := ShaderMaterial.new()


func _ready() -> void:
	var quad := QuadMesh.new()
	quad.size = Vector2(height * texture.get_width() / texture.get_height(), height)
	quad.center_offset = Vector3(0.0, height * (0.5 - foot_padding), 0.0)
	mesh = quad
	_material.set_shader_parameter("tex", texture)
	material_override = _material
	set_method(Method.SCISSOR)


func set_method(method: Method) -> void:
	_material.shader = load(SHADERS[method])


func set_tint(tint: Color) -> void:
	_material.set_shader_parameter("tint", tint)
