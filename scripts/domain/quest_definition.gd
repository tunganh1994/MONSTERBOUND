class_name QuestDefinition
extends RefCounted
## One quest: who gives it, what counts, which lines are spoken in each state.

const NOT_STARTED := "not_started"
const ACTIVE := "active"
const READY := "ready"
const COMPLETED := "completed"
const STATES: Array[String] = [NOT_STARTED, ACTIVE, READY, COMPLETED]

var id: String
var giver: String
var name_key: String
var objective_kind: String
var objective_count: int
## Species given to the player when the quest starts.
var starter: String
## State -> text key.
var journal: Dictionary[String, String] = {}
## State -> Array of text keys.
var dialogue: Dictionary[String, PackedStringArray] = {}
