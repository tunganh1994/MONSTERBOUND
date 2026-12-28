class_name SaveCodec
extends RefCounted
## GameState <-> plain JSON data. Everything read from a file is checked here (ADR-0005).

const VERSION := 1
const POSITION_LIMIT := 1000.0


static func encode(state: GameState) -> Dictionary:
	var party: Array = []
	for member in state.party.members:
		party.append({"uid": member.uid, "species": member.species_id, "hp": member.hp})
	var quests := {}
	for id in state.quests:
		quests[id] = {"state": state.quests[id].state, "count": state.quests[id].count}
	return {
		"save_version": VERSION,
		"player": {"x": state.player_position.x, "z": state.player_position.y},
		"next_uid": state.next_uid,
		"party": party,
		"quests": quests,
	}


## Version of the data, or 0 when it is not a save at all.
static func version_of(data: Variant) -> int:
	if data is Dictionary and _is_whole(data.get("save_version"), 1, 1000000):
		return int(data["save_version"])
	return 0


## Returns null when anything is missing, of the wrong type, out of range or unknown.
## A future version adds one step per old version here, from N to N + 1.
static func decode(data: Variant, catalog: ContentCatalog) -> GameState:
	if version_of(data) != VERSION:
		return null
	var state := GameState.new()
	var player: Variant = data.get("player")
	if not player is Dictionary or not _is_coordinate(player.get("x")) or not _is_coordinate(player.get("z")):
		return null
	state.player_position = Vector2(player["x"], player["z"])
	if not _is_whole(data.get("next_uid"), 1, 1 << 50):
		return null
	state.next_uid = int(data["next_uid"])
	if not _read_party(data.get("party"), state, catalog) or not _read_quests(data.get("quests"), state, catalog):
		return null
	return state


static func _read_party(list: Variant, state: GameState, catalog: ContentCatalog) -> bool:
	if not list is Array or list.size() > Party.MAX_SIZE:
		return false
	for entry: Variant in list:
		if not entry is Dictionary or not entry.get("uid") is String or not entry.get("species") is String:
			return false
		var species: CreatureDefinition = catalog.creatures.get(entry["species"])
		if species == null or not _is_whole(entry.get("hp"), 0, 1 << 30):
			return false
		var creature := CreatureInstance.new(entry["uid"], species)
		# Balancing may have lowered the maximum since the game was saved.
		creature.hp = mini(int(entry["hp"]), species.max_hp)
		if not state.party.add(creature):
			return false
	return true


static func _read_quests(list: Variant, state: GameState, catalog: ContentCatalog) -> bool:
	if not list is Dictionary:
		return false
	for id: Variant in list:
		var entry: Variant = list[id]
		if not catalog.quests.has(id) or not entry is Dictionary:
			return false
		if not entry.get("state") in QuestDefinition.STATES or not _is_whole(entry.get("count"), 0, 1000):
			return false
		var progress := state.quest(id)
		progress.state = entry["state"]
		progress.count = int(entry["count"])
	return true


## JSON has only floats, so whole numbers are checked and turned back into int.
static func _is_whole(value: Variant, low: int, high: int) -> bool:
	return (value is float or value is int) and value == floorf(value) and value >= low and value <= high


static func _is_coordinate(value: Variant) -> bool:
	return (value is float or value is int) and absf(value) <= POSITION_LIMIT
