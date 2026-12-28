class_name BattleAction
extends RefCounted
## What one side wants to do this turn. The player and the AI build the same objects.

enum Kind { MOVE, SWITCH, CAPTURE, FLEE }

var kind: Kind
## Move id for MOVE, creature uid for SWITCH.
var target: String


func _init(new_kind: Kind, new_target := "") -> void:
	kind = new_kind
	target = new_target


func equals(other: BattleAction) -> bool:
	return kind == other.kind and target == other.target
