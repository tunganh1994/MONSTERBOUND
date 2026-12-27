# DEVELOPMENT WORKFLOW

## Roles
- Product Owner (you): approves scope, priorities and major decisions.
- Nexus: product/game/technical architecture, specification and review.
- Claude Code: repository inspection, implementation, tests and documentation updates.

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
