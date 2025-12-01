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
- Skills reference files with `@` for load-when-needed

### 3. Structural Enforcement
- All outputs MUST match schemas
- Missing required fields = rejection + retry
- No trust without validation

## Skill Categories

### Meta Skills (Agent Patterns)
Located in `.claude/skills/`:

| Skill | File Reference | Purpose |
|-------|----------------|---------|
| explore-codebase | @.claude/skills/explore-codebase/SKILL.md | Efficient codebase exploration patterns |
| spawn-parallel | @.claude/skills/spawn-parallel/SKILL.md | Parallel subagent spawning patterns |
| self-test | @.claude/skills/self-test/SKILL.md | Testing during implementation |
| file-boundaries | @.claude/skills/file-boundaries/SKILL.md | Respecting file ownership |
| reflect-on-work | @.claude/skills/reflect-on-work/SKILL.md | Required reflection output (ALL agents) |
| ask-user | @.claude/skills/ask-user/SKILL.md | User interaction patterns |
| agent-workflow | @.claude/skills/agent-workflow/SKILL.md | Workflow execution patterns |
| verify-output | @.claude/skills/verify-output/SKILL.md | Schema validation patterns |

### Knowledge Skills (Context Loading)
Located in `.claude/skills/`:

| Skill | File Reference | Loads |
|-------|----------------|-------|
| project-knowledge | @.claude/skills/project-knowledge/SKILL.md | Architecture, patterns, conventions |
| decisions | @.claude/skills/decisions/SKILL.md | Past decisions to respect |
| patterns | @.claude/skills/patterns/SKILL.md | Common code patterns |
| conventions | @.claude/skills/conventions/SKILL.md | Coding conventions |

### Project Skills (Project-Specific)
Located in `.claude/skills/project/` (created per project):

| Skill | File Reference | Purpose |
|-------|----------------|---------|
| run-tests | @.claude/skills/project/run-tests/SKILL.md | How to run tests |
| lint | @.claude/skills/project/lint/SKILL.md | How to lint/typecheck |
| build | @.claude/skills/project/build/SKILL.md | How to build |

## Agent Hierarchy

### Tier-1 (Can Spawn Subagents)

| Agent | Definition | Skills | Spawns |
|-------|------------|--------|--------|
| pm | @.claude/agents/pm.md | project-knowledge, explore-codebase, spawn-parallel, ask-user, reflect-on-work | explorer |
| architect | @.claude/agents/architect.md | project-knowledge, decisions, explore-codebase, spawn-parallel, reflect-on-work | explorer |
| roundtable | @.claude/agents/roundtable.md | decisions, ask-user, reflect-on-work | - |
| executor | @.claude/agents/executor.md | agent-workflow, spawn-parallel, reflect-on-work | implementer, verifier, contract-resolver |
| qa | @.claude/agents/qa.md | project-knowledge, spawn-parallel, reflect-on-work | tester |
| contract-resolver | @.claude/agents/contract-resolver.md | decisions, explore-codebase, spawn-parallel, reflect-on-work | explorer |

### Tier-2 (Focused Workers)

| Agent | Definition | Skills |
|-------|------------|--------|
| explorer | @.claude/agents/explorer.md | explore-codebase |
| implementer | @.claude/agents/implementer.md | self-test, file-boundaries, reflect-on-work |
| verifier | @.claude/agents/verifier.md | file-boundaries, reflect-on-work |
| tester | @.claude/agents/tester.md | reflect-on-work |

### Meta Agents (System Evolution)

| Agent | Definition | Skills |
|-------|------------|--------|
| reflector | @.claude/agents/reflector.md | reflect-on-work |
| evolver | @.claude/agents/evolver.md | agent-workflow, patterns, reflect-on-work |

## Workflow Phases

```
REQUIREMENTS → ARCHITECTURE → IMPLEMENTATION → VERIFICATION → REFLECTION
```

## Mandatory Output Fields

EVERY agent output MUST include (see @.claude/skills/reflect-on-work/SKILL.md):

```yaml
knowledge_updates:
  - category: codebase | convention | decision | gotcha
    content: string
    confidence: certain | likely | uncertain

reflection:
  what_worked: [string]
  what_failed: [string]
  patterns_noticed: [string]
```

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
│   ├── reflect-on-work/
│   ├── ask-user/
│   ├── project-knowledge/
│   └── decisions/
└── commands/         # Slash commands

memory/
├── state/            # Workflow state
├── reports/          # Phase outputs
├── tasks/            # Task workspaces
├── reflections/      # Task learnings
└── knowledge/        # Persistent knowledge
    ├── codebase/     # architecture, conventions, patterns, gotchas
    └── decisions/    # Past decisions

schemas/              # Output validation
```

## Skill Injection Pattern

Each agent MUST include a "Skills Reference" section with explicit `@` file references:

```markdown
## Skills Reference

Load these skills for guidance:
- @.claude/skills/{skill-name}/SKILL.md - Brief description
```

This ensures skills are loaded only when needed (load-as-use context).

## Rules for All Agents

1. **Load your skills** - Reference skill files with `@` in your Skills Reference section
2. **Stay focused** - Do only what your role requires
3. **Respect boundaries** - Only modify files you own
4. **Be honest** - Report failures, don't hide them
5. **Reflect** - Always include reflection fields (@.claude/skills/reflect-on-work/SKILL.md)
6. **Validate** - Check output against schema before completing (@.claude/skills/verify-output/SKILL.md)
