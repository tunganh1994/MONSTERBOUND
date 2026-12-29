class_name LayeredFigure
extends MeshInstance3D
## A person assembled from the parts of one drawing and moved like a paper puppet: breathing,
## wind in hair and clothes, blinking and talking. All parts share one atlas and one draw call.
## The rig file is written by tools/characters/. Origin between the feet.

const SCHEMA_VERSION := 1
## Distance between two parts, so that the depth test keeps their order. In metres.
const LAYER_GAP := 0.002
const BREATH_TIME := 3.0
const BLINK_TIME := 0.2
const MOUTHS: Array[String] = ["mouth_open_small", "mouth_open_wide", "mouth_closed", "mouth_round", "mouth_open_small", "mouth_closed"]
## Time of two steps while walking.
const WALK_TIME := 0.6
const MOUTH_RATE := 8.0
const LETTERS_PER_SECOND := 18.0
## One is chosen per line of a conversation, in this order.
const GESTURES: Array[String] = ["hand_r_open", "hand_r_relaxed", "hand_r_point"]

var _parts: Array = []
## Slot -> name of the part that is visible.
var _shown := {}
var _origin := Vector2.ZERO
var _metres_per_pixel := 1.0
var _atlas_size := Vector2.ONE
var _time := 0.0
var _next_blink := 2.0
var _talk_left := 0.0
var _lines := 0
## Steps on the spot, towards the camera. The caller moves the node.
var walking := false
## 0 to 1: how far the figure has got into its walk.
var _stride := 0.0
var _step := 0.0
var _names := {}
## 0 to 1: how far the talking hand is raised.
var _lift := 0.0
var _mesh := ArrayMesh.new()


## pitch is the downward angle of the camera; the card is stretched to cancel its effect.
static func create(rig_path: String, height: float, pitch_degrees: float) -> LayeredFigure:
	var rig: Variant = JSON.parse_string(FileAccess.get_file_as_string(rig_path)) if FileAccess.file_exists(rig_path) else null
	if not rig is Dictionary or int(rig.get("schema_version", 0)) != SCHEMA_VERSION:
		push_error("Unusable rig file: " + rig_path)
		return null
	var figure := LayeredFigure.new()
	figure._setup(rig, load(rig_path.get_base_dir().path_join(rig["atlas"])), height)
	figure.scale.y = 1.0 / cos(deg_to_rad(pitch_degrees))
	return figure


func _setup(rig: Dictionary, atlas: Texture2D, height: float) -> void:
	_parts = rig["parts"]
	_origin = Vector2(rig["origin_x"], rig["baseline_y"])
	_metres_per_pixel = height / float(rig["figure_px"])
	_atlas_size = atlas.get_size()
	for part: Dictionary in _parts:
		_names[part["name"]] = true
		if part["slot"] != "" and part["shown"]:
			_shown[part["slot"]] = part["name"]
	var material := StandardMaterial3D.new()
	material.albedo_texture = atlas
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
	material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = true
	material_override = material
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Room for the movement, so that the figure is never culled while a part is on screen.
	custom_aabb = AABB(Vector3(-height * 0.6, -0.1, -0.1), Vector3(height * 1.2, height * 1.2, 0.3))
	mesh = _mesh
	# The world stands still during a conversation, but the speaker must keep moving.
	process_mode = Node.PROCESS_MODE_ALWAYS
	_draw_parts()


## Moves the mouth and one hand for as long as the text takes to say.
func talk(text: String) -> void:
	_talk_left = maxf(1.0, text.length() / LETTERS_PER_SECOND)
	_show("hand_r", GESTURES[_lines % GESTURES.size()])
	_lines += 1


func hush() -> void:
	_talk_left = 0.0
	_lines = 0


func is_talking() -> bool:
	return _talk_left > 0.0


## Keeps the present part if the character was drawn without the wanted one.
func _show(slot: String, part_name: String) -> void:
	if _names.has(part_name):
		_shown[slot] = part_name


func shown(slot: String) -> String:
	return _shown.get(slot, "")


func _process(delta: float) -> void:
	_time += delta
	_talk_left = maxf(0.0, _talk_left - delta)
	_lift = move_toward(_lift, 1.0 if is_talking() else 0.0, delta * 4.0)
	if _lift == 0.0:
		_show("hand_r", "hand_r_relaxed")
	_show("mouth", MOUTHS[int(_time * MOUTH_RATE) % MOUTHS.size()] if is_talking() else "mouth_smile")
	_show("brows", "brows_raised" if is_talking() and fmod(_time, 2.6) < 0.9 else "brows_neutral")
	_show("eyes", _eyes())
	_stride = move_toward(_stride, 1.0 if walking else 0.0, delta * 8.0)
	_step = fmod(_step + delta / WALK_TIME, 1.0) if _stride > 0.0 else 0.0
	_draw_parts()


func _eyes() -> String:
	var since := _time - _next_blink
	if since < 0.0:
		return "eyes_open"
	if since > BLINK_TIME:
		_next_blink = _time + randf_range(1.8, 4.5)
		return "eyes_open"
	return "eyes_closed" if absf(since - BLINK_TIME * 0.5) < BLINK_TIME * 0.25 else "eyes_half"


func _draw_parts() -> void:
	var breath := sin(_time * TAU / BREATH_TIME)
	var nod := sin(_time * 5.0) * 2.0 * _lift
	var step := sin(_step * TAU) * _stride
	# The body is highest while one foot passes the other.
	var bounce := -10.0 * absf(step)
	var rise := {
		"": 0.0, "body": -2.2 * breath + bounce, "head": -3.0 * breath + nod + bounce * 0.8,
		"leg_l": -34.0 * maxf(0.0, step), "leg_r": -34.0 * maxf(0.0, -step),
		"arm_l": bounce + 10.0 * step, "arm_r": bounce - 10.0 * step,
	}
	var swing := {"arm_l": -9.0 * step, "arm_r": -9.0 * step}
	var points := PackedVector3Array()
	var uvs := PackedVector2Array()
	var colors := PackedColorArray()
	var indices := PackedInt32Array()
	for i in _parts.size():
		var part: Dictionary = _parts[i]
		if part["slot"] != "" and _shown[part["slot"]] != part["name"]:
			continue
		var region := Rect2(part["region"][0], part["region"][1], part["region"][2], part["region"][3])
		var centre := Vector2(part["centre"][0], part["centre"][1])
		var pivot := Vector2(part["pivot"][0], part["pivot"][1])
		var half := region.size * Vector2(part["scale"][0], part["scale"][1]) * 0.5
		var shift := Vector2(0.0, rise[part["follow"]])
		# The rig counts angles against the clock, the drawing has y downwards.
		var angle := -deg_to_rad(part["rotation"] + part["sway"] * 1.6 * sin(_time * 1.9 + centre.x * 0.01)
				+ part["swing"] * (5.0 + 4.0 * _stride) * sin(_time * TAU / 1.5) + swing.get(part["follow"], 0.0))
		if part["slot"] == "hand_r" and part["name"] != "hand_r_relaxed":
			angle += deg_to_rad(6.0 * sin(_time * 4.0)) * _lift
			shift.y -= 14.0 * _lift
		var first := points.size()
		for corner: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
			var at := (centre + corner * half - pivot).rotated(angle) + pivot + shift - _origin
			points.append(Vector3(at.x * _metres_per_pixel, -at.y * _metres_per_pixel, i * LAYER_GAP))
			var side := Vector2(-corner.x if part["flip"] else corner.x, corner.y)
			uvs.append((region.get_center() + side * region.size * 0.5) / _atlas_size)
			colors.append(Color(part["tint"], part["tint"], part["tint"]))
		indices.append_array([first, first + 1, first + 2, first, first + 2, first + 3])
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = points
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = indices
	_mesh.clear_surfaces()
	_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
