class_name BattleAi
extends RefCounted
## Basic wild AI. Picks from the same legal actions and formulas as the player.

## How often it takes the move that hurts most; otherwise it picks any legal move.
const BEST_MOVE_CHANCE := 0.6


static func choose(
	legal: Array[BattleAction], own: CreatureDefinition, target: CreatureDefinition,
	catalog: ContentCatalog, rng: RandomNumberGenerator
) -> BattleAction:
	var moves := legal.filter(
		func(action: BattleAction) -> bool: return action.kind == BattleAction.Kind.MOVE
	)
	if rng.randf() >= BEST_MOVE_CHANCE:
		return moves[rng.randi_range(0, moves.size() - 1)]
	var best: BattleAction = moves[0]
	var best_value := -1.0
	for action: BattleAction in moves:
		var move := catalog.moves[action.target]
		var value := move.accuracy / 100.0 * BattleRules.damage(move, own, target, catalog, false, 1.0)
		if value > best_value:
			best_value = value
			best = action
	return best
