# Workflow Routing

Use this file when choosing the sequence for multi-step work. It is a routing
map only; load the owning `SKILL.md` before executing details.

## Core Sequences

| User intent | Sequence |
|---|---|
| Implement a feature | `/ag-plan` -> `/ag-cook` -> `/ag-test` -> `/ag-code-review` |
| Execute an existing plan | `/ag-cook <plan-path>` |
| Quick implementation | `/ag-cook --fast` |
| Bug, error, failed test, or CI failure | `/ag-fix` |
| Investigate before deciding | `/ag-scout` -> `/ag-debug` -> `/ag-brainstorm` -> `/ag-plan` |
| Review a PR | `/ag-review-pr <PR>` |
| Fix review feedback | `/ag-review-pr <PR> --fix` or `/ag-fix --parallel` |
| Ship a completed branch | `/ag-ship` |
| Explain work visually | `/ag-preview --explain` or `/ag-preview --html --diff` |
| Update project docs | `/ag-docs update` |

## Implementation Owner

- Use `/ag-cook` for known feature scope after requirements are clear.
- Use `/ag-fix` for concrete bugs, errors, test failures, and CI failures.
- Use `/ag-plan` when work needs architecture, phases, file ownership, or TDD
  structure.
- Use `/ag-test` for verification-only work.
- Use `/ag-ship` only after implementation, tests, and review are done.

## Handoff Rules

- Domain skill first, workflow skill second. Example: for a React feature,
  route to `/ag-frontend-development`, then execute through `/ag-plan` and
  `/ag-cook` if implementation is needed.
- For visual explanations, load
  `../../preview/references/visual-explanation-routing.md`.
- For documentation changes, load
  `../../docs/references/documentation-management.md` or invoke
  `/ag-docs update`.
- For ambiguous skill choice, load
  `../../find-skills/references/domain-routing.md`.

## Post-Implementation

- Review high-risk, cross-module, or public-contract changes before shipping.
- Update docs only when behavior, setup, commands, architecture, security
  posture, public contracts, or future maintainer decisions changed.
- Journal when a workflow creates durable decisions or debugging lessons.
