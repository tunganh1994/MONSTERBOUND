# ARCHITECTURE OVERVIEW

## Architectural goals
- Domain rules remain testable without rendering or scene tree.
- Content is data-driven but validated.
- Systems communicate through explicit interfaces and events.
- Platform-specific details stay behind adapters.
- Architecture scales by feature, not by one giant manager.

## Dependency sketch
```text
Presentation (Scenes / UI / Animation / Input)
             |
             v
Application (Use Cases / Coordinators)
             |
             v
Domain (Rules / Entities / Value Objects)
             ^
             |
Infrastructure (Save / Files / Repositories / Platform)
```

Infrastructure may implement interfaces required by Application/Domain; domain code must not import UI or concrete platform APIs.

## Feature boundaries
- World: movement, map, interaction, encounter trigger.
- Creatures: definitions, instances, growth, evolution.
- Battle: state, actions, rules, effects, AI.
- Capture: capture resolution and ownership transfer.
- Inventory: item definitions and runtime quantities.
- Quest: objectives, conditions and rewards.
- Dialogue: nodes, conditions, choices and localization.
- Save: serialization, validation, migration and recovery.

## Rules
- Stable IDs for all persistent entities.
- No direct UI-to-domain mutation bypassing application validation.
- No battle formulas inside UI scripts.
- No arbitrary cross-feature singleton access.
- Prefer explicit constructor/dependency injection where practical.
- Use signals/events for notifications, not hidden command execution.
