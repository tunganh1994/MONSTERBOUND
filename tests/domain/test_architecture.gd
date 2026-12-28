extends GutTest
## Dependency direction of ADR-0004.

const FORBIDDEN := {
	"domain": ["Node", "get_tree", "FileAccess", "DirAccess", "Input.", "DisplayServer", "OS.", "SaveStore", "SaveCodec", "ContentLoader", "GameSession", "preload(", "load("],
	"application": ["Node", "get_tree", "FileAccess", "DirAccess", "Input.", "DisplayServer", "OS.", "preload(", " load("],
}


func test_inner_layers_do_not_use_scenes_files_or_input() -> void:
	for layer: String in FORBIDDEN:
		var folder := "res://scripts/%s/" % layer
		var files := Array(DirAccess.get_files_at(folder)).filter(
			func(file: String) -> bool: return file.ends_with(".gd")
		)
		assert_gt(files.size(), 0)
		for file: String in files:
			var code := ""
			for line in FileAccess.get_file_as_string(folder + file).split("\n"):
				code += line.get_slice("#", 0) + "\n"
			for word: String in FORBIDDEN[layer]:
				assert_false(code.contains(word), "%s uses %s" % [file, word])
