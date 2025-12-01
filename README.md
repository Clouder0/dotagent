# Dotagent

A multi-agent development workflow system for Claude Code. Provides structured, parallel, self-evolving agent orchestration.

## Core Concepts

### Multi-Agent Hierarchy

```
ORCHESTRATOR (main Claude Code session)
│
├─► PM (requirements) ──► Explorers (parallel)
│
├─► Architects (parallel) ──► Explorers (parallel)
│
├─► Roundtable (synthesis + user approval)
│
├─► Executor ──► Implementers (parallel)
│            └─► Verifiers (parallel)
│            └─► Contract Resolver
│
├─► QA ──► Testers (parallel)
│
└─► Reflector ──► Evolver (periodic)
```

### Key Principles

1. **Context Isolation** - Each agent gets only what it needs
2. **Parallel Execution** - Independent tasks run concurrently
3. **File-Based State** - All communication through structured files
4. **Structural Enforcement** - Schemas validate all outputs
5. **Self-Evolution** - System improves based on reflections

## Installation

```bash
# Add as git submodule
git submodule add https://github.com/Clouder0/dotagent.git dotagent

# Initialize in your project
./dotagent/scripts/init.sh
```

## Usage

### Commands

| Command | Purpose |
|---------|---------|
| `/dotagent/develop <goal>` | Full development workflow |
| `/dotagent/explore <query>` | Quick codebase exploration |
| `/dotagent/implement <task>` | Quick implementation (small changes) |
| `/dotagent/reflect` | Capture learnings from recent work |
| `/dotagent/evolve` | Analyze reflections, propose improvements |

### Workflow Phases

```
REQUIREMENTS → ARCHITECTURE → IMPLEMENTATION → VERIFICATION → REFLECTION
```

1. **Requirements** - PM gathers and clarifies needs with user
2. **Architecture** - Parallel architects design solutions
3. **Implementation** - Executor orchestrates parallel implementers
4. **Verification** - QA runs comprehensive tests
5. **Reflection** - Capture learnings for evolution

## Project Structure

```
dotagent/
├── .claude/
│   ├── agents/          # Subagent definitions
│   ├── commands/        # Slash commands
│   └── skills/          # Auto-loaded knowledge
├── workflows/           # Workflow definitions
├── schemas/             # Output validation schemas
├── memory/              # Runtime state and knowledge
│   ├── state/           # Workflow state
│   ├── reports/         # Phase outputs
│   ├── tasks/           # Task workspaces
│   ├── reflections/     # Task learnings
│   ├── evolution/       # Improvement proposals
│   └── knowledge/       # Persistent knowledge
│       ├── codebase/    # Architecture, conventions, patterns
│       ├── decisions/   # Past decisions with rationale
│       └── meta/        # System improvement history
├── scripts/
│   └── init.sh          # Project initialization
├── CLAUDE.md            # Agent constitution
└── README.md
```

## Agents

### Tier-1 (Can spawn subagents)

| Agent | Role | Spawns |
|-------|------|--------|
| pm | Requirements gathering | explorer |
| architect | Technical design | explorer |
| roundtable | Design synthesis | - |
| executor | Implementation orchestration | implementer, verifier, contract-resolver |
| qa | System verification | tester |

### Tier-2 (Focused workers)

| Agent | Role |
|-------|------|
| explorer | Fast codebase scouting |
| implementer | Focused code writing |
| verifier | Independent verification |
| tester | Test execution |
| contract-resolver | Resolve blocked tasks |
| reflector | Extract learnings |
| evolver | Propose improvements |

## Knowledge System

### Skills (Auto-loaded)

- **project-knowledge** - Architecture and structure
- **conventions** - Coding standards
- **patterns** - Common code patterns
- **decisions** - Past architectural decisions
- **agent-workflow** - System orchestration

### Knowledge Files

Edit these to teach the system about your project:

- `memory/knowledge/codebase/architecture.yaml`
- `memory/knowledge/codebase/conventions.yaml`
- `memory/knowledge/codebase/patterns.yaml`
- `memory/knowledge/codebase/gotchas.yaml`

## Evolution

The system improves itself:

1. **Reflection** - After each task, learnings are captured
2. **Evolution** - Periodically, reflections are analyzed
3. **Proposals** - Improvements require human approval
4. **Application** - Changes are versioned in git

Trigger manually with `/dotagent/evolve` or wait for automatic trigger (10+ reflections).

## Configuration

After running `init.sh`, your project will have:

```
your-project/
├── .claude/
│   ├── agents/dotagent -> symlink
│   ├── commands/dotagent -> symlink
│   └── skills/dotagent -> symlink
├── memory/              # Your project's state
├── dotagent/            # Submodule
└── CLAUDE.md            # Copied, customize freely
```

## License

MIT
