class_name Aris2dCamera
extends Camera3D
## Fixed oblique camera of the ARIS-2D-001 prototype. Angle, framing and the size of Aris were
## measured on the picture supplied by the Product Owner.

const PITCH_DEGREES := 28.0
const FOV_DEGREES := 20.0
## Height of the visible area at the target, in metres.
const VIEW_HEIGHT := 11.33
## Height of Aris in metres. With it he fills about 27% of the screen at his place in the picture.
const FIGURE_HEIGHT := 2.55


func _init() -> void:
	fov = FOV_DEGREES
	near = 0.5
	far = 160.0
	position = _place()
	rotation = Vector3(-deg_to_rad(PITCH_DEGREES), 0.0, 0.0)


static func _place() -> Vector3:
	var pitch := deg_to_rad(PITCH_DEGREES)
	return Vector3(0.0, sin(pitch), cos(pitch)) * VIEW_HEIGHT * 0.5 / tan(deg_to_rad(FOV_DEGREES * 0.5))


## Point on the height y seen at a relative position of the 16:9 picture (0..1, top left origin).
static func point_at(u: float, v: float, y := 0.0) -> Vector3:
	var half := tan(deg_to_rad(FOV_DEGREES * 0.5))
	var origin := _place()
	var ray := Vector3((u - 0.5) * 2.0 * half * 16.0 / 9.0, (0.5 - v) * 2.0 * half, -1.0)
	ray = ray.rotated(Vector3.RIGHT, -deg_to_rad(PITCH_DEGREES))
	return origin + ray * ((y - origin.y) / ray.y)
