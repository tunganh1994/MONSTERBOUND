class_name ContentLoader
extends RefCounted
## Reads the JSON files in content/ into a ContentCatalog and checks them.
## Problems are collected in `errors`; content with errors must not be used.

const ROOT := "res://content"

var errors: Array[String] = []

var _root: String


func _init(root := ROOT) -> void:
	_root = root


func load_all() -> ContentCatalog:
	var catalog := ContentCatalog.new()
	_load_types(catalog)
	for entry: Variant in _list(_read(_root + "/moves/moves.json"), "moves", "moves"):
		_add_move(catalog, entry)
	for file in _files("creatures"):
		_add_creature(catalog, _read(file))
	for file in _files("quests"):
		_add_quest(catalog, _read(file))
	for file in _files("encounters"):
		_add_encounter(catalog, _read(file))
	return catalog


func _files(folder: String) -> Array[String]:
	var found: Array[String] = []
	for file in DirAccess.get_files_at(_root + "/" + folder):
		if file.ends_with(".json"):
			found.append("%s/%s/%s" % [_root, folder, file])
	if found.is_empty():
		errors.append("%s: no content files" % folder)
	return found


func _read(path: String) -> Dictionary:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if data is Dictionary and data.get("schema_version") == 1.0:
		return data
	errors.append("%s: not a JSON object with schema_version 1" % path)
	return {}


# --- checked access ----------------------------------------------------------

func _text(data: Dictionary, key: String, where: String) -> String:
	var value: Variant = data.get(key)
	if value is String and value != "":
		return value
	errors.append("%s: '%s' must be text" % [where, key])
	return ""


func _number(data: Dictionary, key: String, where: String, low: float, high: float) -> float:
	var value: Variant = data.get(key)
	if value is float and value >= low and value <= high:
		return value
	errors.append("%s: '%s' must be a number from %s to %s" % [where, key, low, high])
	return low


func _whole(data: Dictionary, key: String, where: String, low: int, high: int) -> int:
	var value := _number(data, key, where, low, high)
	if value != floorf(value):
		errors.append("%s: '%s' must be a whole number" % [where, key])
	return int(value)


func _list(data: Dictionary, key: String, where: String) -> Array:
	var value: Variant = data.get(key)
	if value is Array and not value.is_empty():
		return value
	errors.append("%s: '%s' must be a list with entries" % [where, key])
	return []


func _object(data: Dictionary, key: String, where: String) -> Dictionary:
	var value: Variant = data.get(key)
	if value is Dictionary:
		return value
	errors.append("%s: '%s' must be an object" % [where, key])
	return {}


## Ids look like "creature.ember_lynx" and are unique.
func _new_id(data: Dictionary, prefix: String, existing: Dictionary) -> String:
	var id := _text(data, "id", prefix)
	if not id.begins_with(prefix + ".") or not id.trim_prefix(prefix + ".").is_valid_ascii_identifier():
		errors.append("%s: bad id '%s'" % [prefix, id])
	if existing.has(id):
		errors.append("%s: id used twice" % id)
	return id


func _known(id: Variant, known: Variant, where: String) -> String:
	if id is String and id in known:
		return id
	errors.append("%s: unknown reference '%s'" % [where, id])
	return ""


# --- definitions -------------------------------------------------------------

func _load_types(catalog: ContentCatalog) -> void:
	var data := _read(_root + "/types/type_chart.json")
	for type: Variant in _list(data, "types", "type_chart"):
		catalog.types.append(str(type))
	var factors := _object(data, "multipliers", "type_chart")
	for attack: String in factors:
		_known(attack, catalog.types, "type_chart")
		var row := _object(factors, attack, "type_chart")
		for defense: String in row:
			_known(defense, catalog.types, "type_chart " + attack)
			_number(row, defense, "type_chart " + attack, 0.0, 4.0)
		catalog.type_factors[attack] = row


func _add_move(catalog: ContentCatalog, entry: Variant) -> void:
	if not entry is Dictionary:
		errors.append("moves: every move must be an object")
		return
	var move := MoveDefinition.new()
	move.id = _new_id(entry, "move", catalog.moves)
	move.name_key = _text(entry, "name_key", move.id)
	move.type = _known(entry.get("type"), catalog.types, move.id)
	move.power = _whole(entry, "power", move.id, 1, 250)
	move.accuracy = _whole(entry, "accuracy", move.id, 1, 100)
	catalog.moves[move.id] = move


func _add_creature(catalog: ContentCatalog, data: Dictionary) -> void:
	var species := CreatureDefinition.new()
	species.id = _new_id(data, "creature", catalog.creatures)
	species.name_key = _text(data, "name_key", species.id)
	for type: Variant in _list(data, "types", species.id):
		species.types.append(_known(type, catalog.types, species.id))
	var stats := _object(data, "base_stats", species.id)
	species.max_hp = _whole(stats, "hp", species.id, 1, 255)
	species.attack = _whole(stats, "attack", species.id, 1, 255)
	species.defense = _whole(stats, "defense", species.id, 1, 255)
	species.speed = _whole(stats, "speed", species.id, 1, 255)
	for move: Variant in _list(data, "moves", species.id):
		species.move_ids.append(_known(move, catalog.moves, species.id))
	species.capture_rate = _whole(data, "capture_rate", species.id, 1, 100)
	catalog.creatures[species.id] = species


func _add_quest(catalog: ContentCatalog, data: Dictionary) -> void:
	var quest := QuestDefinition.new()
	quest.id = _new_id(data, "quest", catalog.quests)
	quest.giver = _text(data, "giver", quest.id)
	quest.name_key = _text(data, "name_key", quest.id)
	var objective := _object(data, "objective", quest.id)
	quest.objective_kind = _known(objective.get("kind"), ["capture"], quest.id)
	quest.objective_count = _whole(objective, "count", quest.id, 1, 99)
	quest.starter = _known(data.get("starter"), catalog.creatures, quest.id)
	var journal := _object(data, "journal", quest.id)
	var dialogue := _object(data, "dialogue", quest.id)
	for state in QuestDefinition.STATES:
		quest.journal[state] = _text(journal, state, quest.id)
		quest.dialogue[state] = PackedStringArray(_list(dialogue, state, quest.id))
	catalog.quests[quest.id] = quest


func _add_encounter(catalog: ContentCatalog, data: Dictionary) -> void:
	var table := EncounterTable.new()
	table.id = _new_id(data, "encounter", catalog.encounters)
	table.safe_distance = _number(data, "safe_distance", table.id, 0.0, 100.0)
	table.chance_per_metre = _number(data, "chance_per_metre", table.id, 0.0, 0.99)
	for entry: Variant in _list(data, "entries", table.id):
		if entry is Dictionary:
			var species := _known(entry.get("species"), catalog.creatures, table.id)
			table.weights[species] = _whole(entry, "weight", table.id, 1, 1000)
	catalog.encounters[table.id] = table
