class_name CreatureDefinition
extends RefCounted
## One species. Static content; individuals refer to it by id (ADR-0006).

var id: String
var name_key: String
var types: Array[String] = []
var max_hp: int
var attack: int
var defense: int
var speed: int
var move_ids: Array[String] = []
## Capture chance in percent on a creature that is almost out of HP.
var capture_rate: int
