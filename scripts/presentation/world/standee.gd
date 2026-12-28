class_name Standee
extends Sprite3D
## A still 2D drawing standing in the 3D scene, feet on the ground. Placeholder art only.

const ART := "res://assets/placeholder/characters/"
## Name -> file, box around the figure as a share of the picture (left, top, right, bottom),
## height in metres, and whether the drawing looks to the left.
const FIGURES := {
	"npc.professor": ["professor.png", [0.2262, 0.0511, 0.8131, 0.9451], 3.0, false],
	"creature.ember_lynx": ["lynx.png", [0.2053, 0.0659, 0.9245, 0.8898], 1.75, true],
	"creature.wave_heron": ["heron.png", [0.0869, 0.0354, 0.875, 0.9429], 2.1, false],
	"creature.azure_pangolin": ["pangolin.png", [0.0879, 0.2117, 0.9352, 0.9291], 1.35, true],
}


static func texture_of(id: String) -> Texture2D:
	return load(ART + FIGURES[id][0])


## The figure without the empty border, for menus.
static func icon_of(id: String) -> AtlasTexture:
	var box := _box_of(id)
	var icon := AtlasTexture.new()
	icon.atlas = texture_of(id)
	icon.region = box
	return icon


static func _box_of(id: String) -> Rect2:
	var size := texture_of(id).get_size()
	var share: Array = FIGURES[id][1]
	var start := Vector2(share[0], share[1]) * size
	return Rect2(start, Vector2(share[2], share[3]) * size - start)


## pitch is the downward angle of the camera; the card is stretched to cancel its effect.
static func create(id: String, pitch_degrees: float, look_left := false) -> Standee:
	var figure: Array = FIGURES[id]
	var box := _box_of(id)
	var sprite := Standee.new()
	sprite.texture = texture_of(id)
	sprite.pixel_size = figure[2] / box.size.y
	sprite.flip_h = figure[3] != look_left
	sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
	sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# The origin of the node is between the feet, so scaling keeps the feet in place.
	sprite.centered = false
	var middle := box.get_center().x
	if sprite.flip_h:
		middle = sprite.texture.get_width() - middle
	sprite.offset = Vector2(-middle, -(sprite.texture.get_height() - box.end.y))
	sprite.scale.y = 1.0 / cos(deg_to_rad(pitch_degrees))
	return sprite


## Soft round shadow on the ground.
static func shadow(width: float) -> Sprite3D:
	var fade := Gradient.new()
	fade.offsets = [0.0, 0.8, 1.0]
	fade.colors = [Color(0.02, 0.2, 0.09, 0.74), Color(0.02, 0.2, 0.09, 0.7), Color(0.02, 0.2, 0.09, 0.0)]
	var blob := GradientTexture2D.new()
	blob.gradient = fade
	blob.width = 128
	blob.height = 128
	blob.fill = GradientTexture2D.FILL_RADIAL
	blob.fill_from = Vector2(0.5, 0.5)
	blob.fill_to = Vector2(1.0, 0.5)
	var sprite := Sprite3D.new()
	sprite.texture = blob
	sprite.axis = Vector3.AXIS_Y
	sprite.pixel_size = width / 128.0
	sprite.scale.z = 0.65
	sprite.position.y = 0.03
	sprite.render_priority = -1
	sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return sprite
