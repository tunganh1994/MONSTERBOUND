class_name SpriteWalker
extends Node
## Picks the sprite frame. Holds no movement rules.
## Walk frames follow the distance covered, not a clock, so the steps always match the speed.
## The strides are drawn for a slow walk. STRIDE stretches them so that the legs do not race at
## full speed; the price is that the feet slide a little.

## Height of Aris in metres, about 2.5 heads.
const FIGURE_HEIGHT := 2.55

enum Facing { DOWN, UP, LEFT, RIGHT }

const IDLE_FPS := 5.0
const STRIDE := 1.3
## Small hop on every step, in metres.
const HOP := 0.09
## Below this distance per second he is pushing against something: stand still.
const MIN_SPEED := 0.25
## A diagonal keeps the current facing until the other axis is clearly stronger.
const TURN_MARGIN := 1.2

@export var sprite: Sprite3D
@export_file("*.json") var sheet_info := "res://assets/placeholder/characters/aris_placeholder_sheet_v02.json"

var facing := Facing.DOWN
var walking := false
var frame_index := 0

var _idle_time := 0.0
var _walked := 0.0
var _idle_frames := 4
var _walk_frames := 6
## Metres the figure stands lower, so that tall grass covers the boots.
var sunk := 0.0
var _ground_y := 0.0
var _cycle_side := 1.0
var _cycle_vertical := 1.0


func _ready() -> void:
	var info: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(sheet_info))
	_idle_frames = int(info["idle_columns"])
	_walk_frames = int(info["walk_columns"])
	# The sheet gives the lengths in figure heights.
	_cycle_side = float(info["cycle_length_side"]) * FIGURE_HEIGHT * STRIDE
	_cycle_vertical = float(info["cycle_length_vertical"]) * FIGURE_HEIGHT * STRIDE
	var rows: Array = info["rows"]
	assert(rows == ["down", "up", "left", "right"], "Sheet rows must follow Facing")
	_place_sprite(info)
	_show()


func advance(direction: Vector2, distance: float, delta: float) -> void:
	var was_walking := walking
	walking = not direction.is_zero_approx() and distance / maxf(delta, 0.0001) > MIN_SPEED
	if not direction.is_zero_approx():
		facing = pick_facing(direction, facing)
	if walking:
		if not was_walking:
			_walked = 0.0
		_walked = fposmod(_walked + distance / cycle_length(), 1.0)
		frame_index = int(_walked * _walk_frames + 1.0) % _walk_frames
	else:
		if was_walking:
			_idle_time = 0.0
		_idle_time += delta
		frame_index = int(_idle_time * IDLE_FPS) % _idle_frames
	_show()


## Ground covered by one walk loop. It is shorter towards and away from the camera.
func cycle_length() -> float:
	return _cycle_side if facing == Facing.LEFT or facing == Facing.RIGHT else _cycle_vertical


static func pick_facing(direction: Vector2, current: Facing) -> Facing:
	var side := absf(direction.x)
	var vertical := absf(direction.y)
	var is_side := current == Facing.LEFT or current == Facing.RIGHT
	var use_side := side * TURN_MARGIN >= vertical if is_side else side > vertical * TURN_MARGIN
	if use_side:
		return Facing.RIGHT if direction.x > 0.0 else Facing.LEFT
	return Facing.DOWN if direction.y > 0.0 else Facing.UP


func face(new_facing: Facing) -> void:
	facing = new_facing
	walking = false
	_show()


func _show() -> void:
	sprite.frame_coords = Vector2i(frame_index + (_idle_frames if walking else 0), facing)
	sprite.position.y = _ground_y - sunk + (absf(sin(_walked * TAU)) * HOP if walking else 0.0)


## The card stands upright so that trees and rocks hide it correctly. It is stretched by
## 1 / cos(pitch), which cancels the squeeze caused by looking down at it.
func _place_sprite(info: Dictionary) -> void:
	var cell: Array = info["cell"]
	var pixel := FIGURE_HEIGHT / float(info["figure_px"])
	var stretch := 1.0 / cos(deg_to_rad(AreaCamera.PITCH_DEGREES))
	sprite.pixel_size = pixel
	sprite.scale = Vector3(1.0, stretch, 1.0)
	# Feet drawn below the baseline are nearer to the camera, so the card moves forward until
	# its lowest pixel touches the ground. On screen the feet stay where the body stands.
	var below: float = (float(cell[1]) - float(info["baseline_px"])) * pixel
	var forward := below / sin(deg_to_rad(AreaCamera.PITCH_DEGREES))
	_ground_y = float(cell[1]) * 0.5 * pixel * stretch
	sprite.position = Vector3(0.0, _ground_y, forward)
