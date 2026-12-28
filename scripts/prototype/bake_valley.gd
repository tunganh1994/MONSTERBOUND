extends SceneTree
## Rebuilds assets/placeholder/valley.scn and icon.png. Needs a real window,
## because headless mode does not keep MultiMesh data:
##   godot --path . -s res://scripts/prototype/bake_valley.gd

const SCENE_PATH := "res://assets/placeholder/valley.scn"
const ICON_PATH := "res://assets/placeholder/icon.png"
const ICON_SOURCE := "res://assets/placeholder/characters/lynx.png"


func _initialize() -> void:
	var started := Time.get_ticks_msec()
	var valley := PrototypeValley.new().build()
	var scene := PackedScene.new()
	var error := scene.pack(valley)
	if error == OK:
		error = ResourceSaver.save(scene, SCENE_PATH, ResourceSaver.FLAG_COMPRESS)
	valley.free()
	if error == OK:
		error = _bake_icon()
	print("Bake: %s, %d ms" % [error_string(error), Time.get_ticks_msec() - started])
	quit(0 if error == OK else 1)


func _bake_icon() -> Error:
	var source := (load(ICON_SOURCE) as Texture2D).get_image()
	source.decompress()
	source.clear_mipmaps()
	source.convert(Image.FORMAT_RGBA8)
	var size := source.get_size()
	var head := source.get_region(Rect2i(
		int(size.x * 0.17), int(size.y * 0.05), int(size.x * 0.62), int(size.x * 0.62)
	))
	head.resize(224, 224, Image.INTERPOLATE_LANCZOS)
	var icon := Image.create(256, 256, false, Image.FORMAT_RGBA8)
	icon.fill(Color("#3fa9f5"))
	icon.blend_rect(head, Rect2i(0, 0, 224, 224), Vector2i(16, 16))
	return icon.save_png(ICON_PATH)
