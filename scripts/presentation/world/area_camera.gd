class_name AreaCamera
extends Camera3D
## Fixed oblique angle measured on the Product Owner's reference picture (ARIS-2D-001).
## Slides sideways with the player and never shows the ends of the area.

const PITCH_DEGREES := 28.0
const FOV_DEGREES := 20.0
## Height of the visible area at the target, in metres.
const VIEW_HEIGHT := 11.33
const FOLLOW_SPEED := 7.0

## Left and right end of the camera's own path.
var limits := Vector2(0.0, 24.0)


func _init() -> void:
	fov = FOV_DEGREES
	near = 0.5
	far = 160.0
	var pitch := deg_to_rad(PITCH_DEGREES)
	position = Vector3(0.0, sin(pitch), cos(pitch)) * VIEW_HEIGHT * 0.5 / tan(deg_to_rad(FOV_DEGREES * 0.5))
	rotation = Vector3(-pitch, 0.0, 0.0)


func follow(x: float, delta: float) -> void:
	position.x = lerpf(position.x, clampf(x, limits.x, limits.y), 1.0 - exp(-FOLLOW_SPEED * delta))


func jump_to(x: float) -> void:
	position.x = clampf(x, limits.x, limits.y)
