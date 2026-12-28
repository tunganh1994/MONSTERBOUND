class_name Aris2dCamera
extends Camera3D
## Fixed oblique camera of the ARIS-2D-001 prototype.
## SPEC shows Aris at 15% of the screen height, REFERENCE matches the size in the supplied picture.

enum View { SPEC, REFERENCE }

const PITCH_DEGREES := 34.0
const FOV_DEGREES := 22.0
const FIGURE_HEIGHT := 1.7
const SHARE: Dictionary[View, float] = {View.SPEC: 0.15, View.REFERENCE: 0.27}
const SPEC_TARGET := Vector3.ZERO

var view := View.SPEC


## Distance at which a figure at the target fills the given share of the screen height.
static func distance_for(share: float) -> float:
	return FIGURE_HEIGHT / share * 0.5 / tan(deg_to_rad(FOV_DEGREES * 0.5))


func _init() -> void:
	fov = FOV_DEGREES
	near = 0.5
	far = 140.0


func show_view(new_view: View, focus := SPEC_TARGET) -> void:
	view = new_view
	var target := SPEC_TARGET if view == View.SPEC else Vector3(focus.x, 0.0, focus.z - 0.8)
	var pitch := deg_to_rad(PITCH_DEGREES)
	position = target + Vector3(0.0, sin(pitch), cos(pitch)) * distance_for(SHARE[view])
	rotation = Vector3(-pitch, 0.0, 0.0)


## Point on the height y seen at a relative position of the 16:9 picture (0..1, top left origin).
static func point_at(u: float, v: float, y := 0.0) -> Vector3:
	var pitch := deg_to_rad(PITCH_DEGREES)
	var half := tan(deg_to_rad(FOV_DEGREES * 0.5))
	var origin := Vector3(0.0, sin(pitch), cos(pitch)) * distance_for(SHARE[View.SPEC])
	var ray := Vector3((u - 0.5) * 2.0 * half * 16.0 / 9.0, (0.5 - v) * 2.0 * half, -1.0)
	ray = ray.rotated(Vector3.RIGHT, -pitch)
	return origin + ray * ((y - origin.y) / ray.y)
