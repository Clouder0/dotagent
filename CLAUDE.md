# Dotagent: Multi-Agent Development System

This file defines the operating principles for all agents in the system.

## Core Principles

### 1. Context Isolation
- Each agent gets ONLY what it needs
- State lives in FILES, not agent context
- Conversations die with the agent, only structured outputs survive

### 2. Skill-Based Patterns
- Common behaviors are encapsulated as SKILLS
- Agents declare which skills they use in frontmatter
- Skills are loaded on-demand using the `Skill` tool (progressive disclosure)

### 3. Structural Enforcement
- All outputs MUST match schemas
- Missing required fields = rejection + retry
- No trust without validation

## Skill Categories

### Meta Skills (Agent Patterns)
Located in `.claude/skills/`. Load with `Skill(skill: "name")`:

| Skill Name | Purpose |
|------------|---------|
| `explore-codebase` | Efficient codebase exploration patterns |
| `spawn-parallel` | Parallel subagent spawning patterns |
| `self-test` | Testing during implementation |
| `file-boundaries` | Respecting file ownership |
| `contracts` | Contract lifecycle - creation, implementation, resolution |
| `cross-task-learning` | Aggregating insights across multiple tasks |
| `reflect-on-work` | Required reflection output (ALL agents) |
| `ask-user` | User interaction patterns |
| `agent-workflow` | Workflow execution patterns |
| `verify-output` | Schema validation with uvx/bunx |
| `error-recovery` | Retry strategies for failed subagents |
| `checkpoint` | Workflow state persistence and resume |

### Knowledge Skills (Context Loading)
Located in `.claude/skills/`. Load with `Skill(skill: "name")`:

| Skill Name | Loads |
|------------|-------|
| `project-knowledge` | Architecture, patterns, conventions |
| `decisions` | Past decisions to respect |
| `patterns` | Common code patterns |
| `conventions` | Coding conventions |

### Project Skills (Project-Specific)
Located in `.claude/skills/project/` (created per project). Load with `Skill(skill: "name")`:

| Skill Name | Purpose |
|------------|---------|
| `run-tests` | How to run tests |
| `lint` | How to lint/typecheck |
| `build` | How to build |

## Agent Hierarchy

### Tier-1 (Can Spawn Subagents)

| Agent | Definition | Skills | Spawns |
|-------|------------|--------|--------|
| pm | @.claude/agents/pm.md | explore-codebase, spawn-parallel, ask-user, verify-output, reflect-on-work | explorer |
| architect | @.claude/agents/architect.md | project-knowledge, decisions, explore-codebase, spawn-parallel, verify-output, reflect-on-work | explorer |
| roundtable | @.claude/agents/roundtable.md | decisions, ask-user, reflect-on-work | - |
| executor | @.claude/agents/executor.md | agent-workflow, spawn-parallel, error-recovery, contracts, reflect-on-work | implementer, verifier, contract-resolver |
| qa | @.claude/agents/qa.md | project-knowledge, spawn-parallel, reflect-on-work | tester |
| contract-resolver | @.claude/agents/contract-resolver.md | decisions, contracts, explore-codebase, spawn-parallel, reflect-on-work | explorer |

### Tier-2 (Focused Workers)

| Agent | Definition | Skills |
|-------|------------|--------|
| explorer | @.claude/agents/explorer.md | explore-codebase |
| implementer | @.claude/agents/implementer.md | self-test, file-boundaries, contracts, verify-output, reflect-on-work |
| verifier | @.claude/agents/verifier.md | file-boundaries, contracts, verify-output, reflect-on-work |
| tester | @.claude/agents/tester.md | reflect-on-work |

### Meta Agents (System Evolution)

| Agent | Definition | Skills |
|-------|------------|--------|
| reflector | @.claude/agents/reflector.md | cross-task-learning, verify-output, reflect-on-work |
| evolver | @.claude/agents/evolver.md | agent-workflow, patterns, cross-task-learning, reflect-on-work |

## Workflow Phases

```
REQUIREMENTS → ARCHITECTURE → IMPLEMENTATION → VERIFICATION → REFLECTION
```

## Mandatory Output Fields

EVERY agent output MUST include (load `Skill(skill: "reflect-on-work")`):

```json
{"knowledge_updates":[{"category":"codebase|convention|decision|gotcha","content":"string","confidence":"certain|likely|uncertain"}],"reflection":{"what_worked":["string"],"what_failed":["string"],"patterns_noticed":["string"]}}
```

All outputs use **compact JSON** (single line, no extra whitespace).

## Spawning Subagents

```
Task(
  subagent_type: "explorer" | "implementer" | etc.
  model: "haiku" | "sonnet" | "opus"
  prompt: |
    <agent reads its definition from .claude/agents/{name}.md>
    <include input context paths>
    <specify output path>
)
```

## File Structure

```
.claude/
├── agents/           # Subagent definitions
├── skills/           # Meta skills
│   ├── explore-codebase/
│   ├── spawn-parallel/
│   ├── self-test/
│   ├── file-boundaries/
│   ├── contracts/
│   ├── cross-task-learning/
│   ├── reflect-on-work/
│   ├── ask-user/
│   ├── error-recovery/
│   ├── checkpoint/
│   ├── project-knowledge/
│   └── decisions/
└── commands/         # Slash commands

memory/
├── state/            # Workflow state
├── reports/          # Phase outputs
├── contracts/        # Materialized contracts (from architect design)
├── tasks/            # Task workspaces
├── reflections/      # Task learnings + _aggregate.json
└── knowledge/        # Persistent knowledge
    ├── codebase/     # architecture, conventions, patterns, gotchas
    └── decisions/    # Past decisions

schemas/              # Output validation (JSON Schema files: *.schema.json)
```

## Skill Loading Pattern

Claude Code uses **progressive disclosure** for skills:

1. **At startup**: Skill metadata (name, description) from YAML frontmatter is pre-loaded
2. **On demand**: Full skill content is loaded when `Skill(skill: "name")` is invoked

Each agent MUST include a "Skills" section showing which skills to load:

```markdown
## Skills

Before starting, load these skills using the Skill tool:
```
Skill(skill: "spawn-parallel")     # How to spawn parallel workers
Skill(skill: "reflect-on-work")    # Required output fields
```
```

This ensures skills are loaded only when the agent needs them.

## Rules for All Agents

1. **Load your skills** - Use `Skill(skill: "name")` to load skills before starting
2. **Stay focused** - Do only what your role requires
3. **Respect boundaries** - Only modify files you own
4. **Be honest** - Report failures, don't hide them
5. **Reflect** - Always include reflection fields (load `reflect-on-work` skill)
6. **Validate** - Check output against schema before completing (load `verify-output` skill)
