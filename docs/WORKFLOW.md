# DEVELOPMENT WORKFLOW

## Roles
- Product Owner (you): approves scope, priorities and major decisions.
- Nexus: product/game/technical architecture, specification and review.
- Claude Code: repository inspection, implementation, tests and documentation updates.

## AI collaboration

- Claude: Primary Developer. Analysis, code, tests, documentation and the summary of each task.
- ChatGPT: Architect, called only when needed.
- Antigravity: Visual Asset Producer and Researcher. It does not accept its own work.

| Work | Claude | ChatGPT | Antigravity | Review rounds |
|---|---|---|---|---|
| Small bug, ordinary code, documentation | Does it | No | No | 0 |
| Architecture, data model, save format | Proposes and does it | Reviews | No | 1, at most 2 |
| Creating or changing images | Reviews with the Style Guide checklist | No | Does it | 1 |
| Choosing a tool or method | Summarizes | If it affects architecture | Researches | 1 |
| Before a release | Does it and tests | Reviews | If visuals changed | 1 |

1. A task that needs more than one agent gets `docs/handoffs/T-xxx_<name>/task.md`, copied from [COLLAB_TASK_TEMPLATE.md](handoffs/COLLAB_TASK_TEMPLATE.md). Small tasks do not.
2. Each called agent writes its own `<agent>_report.md` there, at most 40 lines: proposal, reasons with decision IDs, risks, open questions.
3. Claude summarizes in `task.md`. The Product Owner decides.
4. Each decision becomes its own row with an ID in the Decision Register, linked to an ADR when it is architectural.

Starting limits, to adjust after T-001: ChatGPT 2 calls per task, Antigravity 2 review calls per task (image generation not counted). At a limit, stop, record the state in `task.md` and tell the Product Owner. Never switch to a paid API without approval.

## Change loop
1. Product Owner describes desired outcome.
2. Nexus converts it into requirements, acceptance criteria and technical constraints.
3. Claude inspects repository and proposes implementation.
4. Product Owner approves plan.
5. Claude implements and tests.
6. Product Owner reviews the result.
7. Nexus reviews architecture/quality and recommends next increment.
8. Accepted changes are merged to `main` or `develop` according to the chosen Git workflow.

## Git recommendation
- `main`: stable, reviewed state.
- `develop`: integration branch if the project benefits from it.
- `feature/<short-name>`: isolated work.
- Commit small coherent changes.
- Do not merge unreviewed large changes directly into `main`.

For a solo project, keep branching lightweight; do not add process overhead without value.
