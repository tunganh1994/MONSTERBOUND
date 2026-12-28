class_name SaveStore
extends RefCounted
## Keeps one save file and its backup. At every moment at least one readable save exists.

enum Status { OK, MISSING, RECOVERED, BROKEN, TOO_NEW }

## Set by tests only: stop writing after this many steps, as if the app had been killed.
var stop_after := 99

var status := Status.MISSING

var _path: String
var _catalog: ContentCatalog


func _init(catalog: ContentCatalog, path := "user://save_1.json") -> void:
	_catalog = catalog
	_path = path


func write(state: GameState) -> bool:
	var steps: Array[Callable] = [
		_write_temporary.bind(SaveCodec.encode(state)), _rotate_backup, _activate_temporary,
	]
	for i in steps.size():
		if i >= stop_after or not steps[i].call():
			return false
	return true


## Loads the save, or the backup when the save is damaged or missing. See `status`.
func read() -> GameState:
	var state := _state_in(_path)
	if state != null:
		status = Status.OK
		return state
	if _is_newer(_path):
		status = Status.TOO_NEW
		return null
	state = _state_in(_backup())
	if state != null:
		status = Status.RECOVERED
		return state
	if _is_newer(_backup()):
		status = Status.TOO_NEW
	elif FileAccess.file_exists(_path) or FileAccess.file_exists(_backup()):
		status = Status.BROKEN
	else:
		status = Status.MISSING
	return null


## Before a new game: the old files are renamed, never deleted.
func set_aside() -> bool:
	var suffix := ".old_%d" % Time.get_unix_time_from_system()
	var done := true
	for file: String in [_path, _backup()]:
		if FileAccess.file_exists(file):
			done = DirAccess.rename_absolute(file, file + suffix) == OK and done
	return done


func _backup() -> String:
	return _path + ".backup"


func _temporary() -> String:
	return _path + ".new"


func _data_in(path: String) -> Variant:
	if not FileAccess.file_exists(path):
		return null
	var json := JSON.new()
	return json.data if json.parse(FileAccess.get_file_as_string(path)) == OK else null


func _state_in(path: String) -> GameState:
	return SaveCodec.decode(_data_in(path), _catalog)


func _is_newer(path: String) -> bool:
	return SaveCodec.version_of(_data_in(path)) > SaveCodec.VERSION


func _write_temporary(data: Dictionary) -> bool:
	if _is_newer(_path):
		return false
	var file := FileAccess.open(_temporary(), FileAccess.WRITE)
	if file == null:
		return false
	var written := file.store_string(JSON.stringify(data, "\t", true, true))
	file.close()
	return written and _state_in(_temporary()) != null


## A damaged save never replaces a good backup.
func _rotate_backup() -> bool:
	if _state_in(_path) == null:
		return true
	return DirAccess.rename_absolute(_path, _backup()) == OK


func _activate_temporary() -> bool:
	return DirAccess.rename_absolute(_temporary(), _path) == OK
