extends GutTest
## Content files and their checks.

const FOLDER := "user://test_content"


func test_project_content_is_valid() -> void:
	var loader := ContentLoader.new()
	var catalog := loader.load_all()
	assert_eq(loader.errors, [] as Array[String])
	assert_eq(catalog.creatures.size(), 3)


func test_every_text_key_has_a_translation() -> void:
	var catalog := ContentLoader.new().load_all()
	var keys: Array[String] = []
	for list: Array in [catalog.creatures.values(), catalog.moves.values(), catalog.quests.values()]:
		for definition: RefCounted in list:
			keys.append(definition.get("name_key"))
	for quest: QuestDefinition in catalog.quests.values():
		for state in QuestDefinition.STATES:
			keys.append(quest.journal[state])
			keys.append_array(quest.dialogue[state])
	for type in catalog.types:
		keys.append("TYPE_" + type.to_upper())
	for locale: String in ["vi", "en"]:
		var texts := TranslationServer.get_translation_object(locale)
		for key in keys:
			assert_ne(str(texts.get_message(key)), "", "%s in %s" % [key, locale])


func _copy_with(file: String, change: Callable) -> Array[String]:
	for folder: String in ["types", "moves", "creatures", "quests", "encounters"]:
		DirAccess.make_dir_recursive_absolute("%s/%s" % [FOLDER, folder])
		for name in DirAccess.get_files_at("%s/%s" % [ContentLoader.ROOT, folder]):
			var path := "%s/%s" % [folder, name]
			var data: Variant = JSON.parse_string(FileAccess.get_file_as_string("%s/%s" % [ContentLoader.ROOT, path]))
			if path == file:
				change.call(data)
			var copy := FileAccess.open("%s/%s" % [FOLDER, path], FileAccess.WRITE)
			copy.store_string(JSON.stringify(data))
			copy.close()
	var loader := ContentLoader.new(FOLDER)
	loader.load_all()
	return loader.errors


func test_mistakes_are_reported() -> void:
	var lynx := "creatures/ember_lynx.json"
	assert_eq(_copy_with("", Callable()).size(), 0)
	assert_gt(_copy_with(lynx, func(d: Dictionary) -> void: d["id"] = "creature.wave_heron").size(), 0, "id used twice")
	assert_gt(_copy_with(lynx, func(d: Dictionary) -> void: d["moves"] = ["move.none"]).size(), 0, "unknown move")
	assert_gt(_copy_with(lynx, func(d: Dictionary) -> void: d["base_stats"]["hp"] = 0).size(), 0, "stat out of range")
	assert_gt(_copy_with(lynx, func(d: Dictionary) -> void: d["base_stats"]["hp"] = "58").size(), 0, "text instead of number")
	assert_gt(_copy_with(lynx, func(d: Dictionary) -> void: d.erase("schema_version")).size(), 0, "no version")
