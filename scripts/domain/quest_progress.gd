class_name QuestProgress
extends RefCounted
## State of one quest in one save.

var state := QuestDefinition.NOT_STARTED
var count := 0


## Counts one finished action. Returns true when the objective has just been met.
func record(kind: String, definition: QuestDefinition) -> bool:
	if state != QuestDefinition.ACTIVE or kind != definition.objective_kind:
		return false
	count += 1
	if count < definition.objective_count:
		return false
	state = QuestDefinition.READY
	return true
