# Skill Activation Matrix

When to activate each skill and tool during fixing workflows.

## Always Activate (ALL Workflows)

| Skill/Tool | Step | Reason |
|------------|------|--------|
| `ag-scout` OR parallel `Explore` | Step 1 | Understand codebase context before diagnosing |
| `ag-debug` | Step 2 | Systematic root cause investigation |
| `ag-sequential-thinking` | Step 2 | Structured hypothesis formation — NO guessing |
| `/ag-project-management` | Step 6 | MANDATORY for sync-back and progress tracking, every fix |

## Task Orchestration (Moderate+ Only)

| Tool | Activate When |
|------|---------------|
| `TaskCreate` | After complexity assessment, create all phase tasks upfront |
| `TaskUpdate` | At start/completion of each phase |
| `TaskList` | Check available unblocked work, coordinate parallel agents |
| `TaskGet` | Retrieve full task details before starting work |

Skip Tasks for Quick workflow (< 3 steps). See `references/task-orchestration.md`.

## Auto-Triggered Activation

| Skill | Auto-Trigger Condition |
|-------|------------------------|
| `ag-problem-solving` | 2+ hypotheses REFUTED in Step 2 diagnosis |
| `ag-sequential-thinking` | Always in Step 2 (mandatory for hypothesis formation) |

## Conditional Activation

| Skill | Activate When |
|-------|---------------|
| `ag-brainstorm` | Multiple valid fix approaches, architecture decision (Deep only) |
| `ag-context-engineering` | Fixing AI/LLM/agent code, context window issues |
| `ag-ai-multimodal` | UI issues, screenshots provided, visual bugs |

## Subagent Usage

| Subagent | Activate When |
|----------|---------------|
| `debugger` | Root cause unclear, need deep investigation (Step 2) |
| `Explore` (parallel) | Scout multiple areas simultaneously (Step 1), test hypotheses (Step 2) |
| `run_command` (parallel) | Verify implementation: typecheck, lint, build, test (Step 5) |
| `researcher` | External docs needed, latest best practices (Deep only) |
| `planner` | Complex fix needs breakdown, multiple phases (Deep only) |
| `tester` | After implementation, verify fix works (Step 5) |
| `ag-code-review` | After fix, verify quality and security (Step 5) |
| `git-manager` | After approval, commit changes (Step 6) |
| `docs-manager` | API/behavior changes need doc updates (Step 6) |
| `fullstaag-developer` | Parallel independent issues (each gets own agent) |

## Parallel Patterns

See `references/parallel-exploration.md` for detailed patterns.

| When | Parallel Strategy |
|------|-------------------|
| Scouting (Step 1) | 2-3 `Explore` agents on different areas |
| Testing hypotheses (Step 2) | 2-3 `Explore` agents per hypothesis |
| Multi-module fix | `Explore` each module in parallel |
| After implementation (Step 5) | `run_command` agents: typecheck + lint + build + test |
| 2+ independent issues | Task trees + `fullstaag-developer` agents per issue |

## Workflow → Skills Map

| Workflow | Skills Activated |
|----------|------------------|
| Quick | `ag-scout` (minimal), `ag-debug`, `ag-sequential-thinking`, `ag-code-review`, `/ag-project-management`, parallel `run_command` verification |
| Standard | Above + Tasks, `ag-problem-solving` (auto), `ag-project-management`, `tester`, parallel `Explore` |
| Deep | All above + `ag-brainstorm`, `ag-context-engineering`, `researcher`, `planner` |
| Parallel | Per-issue Task trees + `ag-project-management` + `fullstaag-developer` agents + coordination via `TaskList` |

## Step → Skills Chain (Mandatory Order)

| Step | Mandatory Chain |
|------|----------------|
| Step 0: Mode | `ask_question` (unless auto/quick detected) |
| Step 1: Scout | `ag-scout` OR 2-3 parallel `Explore` → map files, deps, tests |
| Step 2: Diagnose | Capture pre-fix state → `ag-debug` → `ag-sequential-thinking` → parallel `Explore` hypotheses → (`ag-problem-solving` if 2+ fail) |
| Step 3: Assess | Classify complexity → create Tasks (moderate+) |
| Step 4: Fix | Implement per workflow → follow root cause |
| Step 5: Verify+Prevent | Iron-law verify → regression test → defense-in-depth → parallel `run_command` verify |
| Step 6: Finalize | Report → `/ag-project-management` (MANDATORY) → `docs-manager` → `TaskUpdate` → `git-manager` → `/ag-journal` |

## Detection Triggers

| Keyword/Pattern | Skill to Consider |
|-----------------|-------------------|
| "AI", "LLM", "agent", "context" | `ag-context-engineering` |
| "stuck", "tried everything" | `ag-problem-solving` |
| "complex", "multi-step" | `ag-sequential-thinking` |
| "which approach", "options" | `ag-brainstorm` |
| "latest docs", "best practice" | `researcher` subagent |
| Screenshot attached | `ag-ai-multimodal` |
