class_name PrototypeDof
extends RefCounted
## Depth of field at the three levels of the M0.2 plan. Mobile uses the built-in
## effect; Compatibility has none, so it uses a full-screen shader instead.

enum Level { OFF, LOW, HIGH }

const FAR_DISTANCE := 34.0
const FAR_TRANSITION := 60.0
const LOW_AMOUNT := 0.05
const HIGH_AMOUNT := 0.10
const LOW_SAMPLES := 8
const HIGH_SAMPLES := 24
## Godot's built-in effect blurs over this many pixels at amount 1.0.
const PIXELS_PER_AMOUNT := 64.0

var level := Level.OFF
var _attributes: CameraAttributesPractical
var _quad: MeshInstance3D
var _material: ShaderMaterial


func _init(camera: Camera3D) -> void:
	if RenderingServer.get_current_rendering_method() == "gl_compatibility":
		_setup_shader(camera)
	else:
		_attributes = CameraAttributesPractical.new()
		_attributes.dof_blur_far_distance = FAR_DISTANCE
		_attributes.dof_blur_far_transition = FAR_TRANSITION
		camera.attributes = _attributes


## Keeps the blur starting at the same place behind the characters.
func set_extra_distance(extra: float) -> void:
	if _quad:
		_material.set_shader_parameter("far_distance", FAR_DISTANCE + extra)
	else:
		_attributes.dof_blur_far_distance = FAR_DISTANCE + extra


func apply(new_level: Level) -> void:
	level = new_level
	var high := level == Level.HIGH
	var amount := HIGH_AMOUNT if high else LOW_AMOUNT
	if _quad:
		_quad.visible = level != Level.OFF
		_material.set_shader_parameter("sample_count", HIGH_SAMPLES if high else LOW_SAMPLES)
		_material.set_shader_parameter("radius_pixels", amount * PIXELS_PER_AMOUNT)
		return
	_attributes.dof_blur_far_enabled = level != Level.OFF
	_attributes.dof_blur_amount = amount
	RenderingServer.camera_attributes_set_dof_blur_quality(
		RenderingServer.DOF_BLUR_QUALITY_HIGH if high else RenderingServer.DOF_BLUR_QUALITY_LOW, false
	)


func _setup_shader(camera: Camera3D) -> void:
	_material = ShaderMaterial.new()
	_material.shader = load("res://shaders/prototype/dof_compatibility.gdshader")
	_material.set_shader_parameter("far_distance", FAR_DISTANCE)
	_material.set_shader_parameter("far_transition", FAR_TRANSITION)
	# Before the sprites, or blended sprites would be painted over.
	_material.render_priority = Material.RENDER_PRIORITY_MIN
	var mesh := QuadMesh.new()
	mesh.size = Vector2(2.0, 2.0)
	_quad = MeshInstance3D.new()
	_quad.mesh = mesh
	_quad.material_override = _material
	_quad.extra_cull_margin = 16384.0
	_quad.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	camera.add_child(_quad)
