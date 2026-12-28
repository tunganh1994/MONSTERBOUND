class_name PrototypeLighting
extends Node3D
## Day and Night light set-ups from the M0.2 plan.
## Day: one sun with shadow, light fog.
## Night: weak moon with shadow, four point lights (two with shadow), glow.

enum Mode { DAY, NIGHT }

## Compatibility adds shadowed lights on top of the ambient light in sRGB space,
## which is too bright. This factor brings its picture close to Mobile.
const COMPATIBILITY_LIGHT_SCALE := 0.33
const LAMP_COLOR := Color(1.0, 0.66, 0.32)
const SHADOW_DISTANCE := 160.0
const FOG_BEGIN := 60.0
const FOG_END := 900.0

var mode := Mode.DAY
## Sprites ignore scene light, so they take this colour instead.
var sprite_tint := Color.WHITE
var _sun := DirectionalLight3D.new()
var _environment := Environment.new()
var _sky := ShaderMaterial.new()
var _bulb := StandardMaterial3D.new()
var _water: Array[Node] = []
var _light_scale := 1.0
var _lamps: Array[OmniLight3D] = []


func setup(bulbs: Array[Node], water: Array[Node]) -> void:
	_water = water
	if RenderingServer.get_current_rendering_method() == "gl_compatibility":
		_light_scale = COMPATIBILITY_LIGHT_SCALE
	_sun.shadow_enabled = true
	_sun.directional_shadow_max_distance = SHADOW_DISTANCE
	_sun.shadow_blur = 0.6
	add_child(_sun)

	_sky.shader = load("res://shaders/prototype/sky.gdshader")
	_environment.background_mode = Environment.BG_SKY
	_environment.sky = Sky.new()
	_environment.sky.sky_material = _sky
	_environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	# Linear keeps the drawn colours; other tonemappers wash them out.
	_environment.tonemap_mode = Environment.TONE_MAPPER_LINEAR
	_environment.fog_enabled = true
	_environment.fog_mode = Environment.FOG_MODE_DEPTH
	_environment.fog_depth_begin = FOG_BEGIN
	_environment.fog_depth_end = FOG_END
	_environment.fog_depth_curve = 1.0
	_environment.fog_density = 0.75
	_environment.fog_sky_affect = 0.0
	_environment.glow_intensity = 0.6
	_environment.glow_hdr_threshold = 1.0
	var world_environment := WorldEnvironment.new()
	world_environment.environment = _environment
	add_child(world_environment)

	_bulb.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	for index in bulbs.size():
		var bulb := bulbs[index] as MeshInstance3D
		bulb.material_override = _bulb
		var lamp := OmniLight3D.new()
		lamp.position = bulb.position
		lamp.light_color = LAMP_COLOR
		lamp.light_energy = 2.2 * (_light_scale if index < 2 else 1.0)
		lamp.omni_range = 12.0
		lamp.shadow_enabled = index < 2
		add_child(lamp)
		_lamps.append(lamp)


func set_extra_distance(extra: float) -> void:
	_sun.directional_shadow_max_distance = SHADOW_DISTANCE + extra
	_environment.fog_depth_begin = FOG_BEGIN + extra
	_environment.fog_depth_end = FOG_END + extra


func apply(new_mode: Mode) -> void:
	mode = new_mode
	var night := mode == Mode.NIGHT
	for lamp in _lamps:
		lamp.visible = night
	_environment.glow_enabled = night
	if night:
		_sun.rotation_degrees = Vector3(-50.0, 35.0, 0.0)
		_sun.light_color = Color("#8fb0ff")
		_sun.light_energy = 0.3 * _light_scale
		_environment.ambient_light_color = Color("#5a6fe0")
		_environment.ambient_light_energy = 0.3
		_environment.fog_light_color = Color("#1c2f78")
		_set_sky("#070d2e", "#16266b", "#35509e", "#5468ac", "#2c3c80")
		_bulb.albedo_color = Color(2.2, 1.5, 0.8)
		sprite_tint = Color("#b4bcf0")
	else:
		_sun.rotation_degrees = Vector3(-42.0, -38.0, 0.0)
		_sun.light_color = Color("#fff3d6")
		_sun.light_energy = 0.86 * _light_scale
		_environment.ambient_light_color = Color("#8fa8ff")
		_environment.ambient_light_energy = 0.42
		_environment.fog_light_color = Color("#4fb0f0")
		_set_sky("#1668d8", "#3fa9f5", "#b5ecff", "#ffffff", "#a9cdf5")
		_bulb.albedo_color = Color("#ffe9b8")
		sprite_tint = Color.WHITE
	for surface: MeshInstance3D in _water:
		surface.material_override.set_shader_parameter("tint", Color("#7486c8") if night else Color.WHITE)


func _set_sky(top: String, middle: String, low: String, cloud: String, cloud_shade: String) -> void:
	_sky.set_shader_parameter("top", Color(top))
	_sky.set_shader_parameter("mid", Color(middle))
	_sky.set_shader_parameter("low", Color(low))
	_sky.set_shader_parameter("cl", Color(cloud))
	_sky.set_shader_parameter("cs", Color(cloud_shade))
