---
name: agent-workflow
description: Multi-agent development workflow system. Load when orchestrating development tasks, spawning subagents, or managing workflow phases.
allowed-tools: Read, Task, Glob
---
# Agent Workflow System

This skill provides the multi-agent workflow orchestration system.

## When to Use

Load when:
- Starting a new development task
- Spawning subagents for parallel work
- Managing workflow phase transitions
- Coordinating multi-agent collaboration

## Core Concepts

### Workflow Phases
1. REQUIREMENTS - PM gathers and clarifies user needs
2. ARCHITECTURE - Architects design solutions in parallel
3. IMPLEMENTATION - Executor manages parallel implementers
4. VERIFICATION - QA validates the implementation
5. REFLECTION - Capture learnings for evolution

### Agent Hierarchy

**Tier-1 (can spawn subagents):**
- PM - Requirements gathering
- Architect - Technical design
- Roundtable - Design synthesis
- Executor - Implementation orchestration
- QA - System verification

**Tier-2 (focused workers):**
- Explorer - Fast codebase scouting
- Implementer - Focused code writing
- Verifier - Independent verification
- Tester - Test execution
- Contract Resolver - Handle blocked tasks
- Reflector - Extract learnings
- Evolver - System improvement

## Agent Prompts

@agents/tier1/pm.md
@agents/tier1/architect.md
@agents/tier1/roundtable.md
@agents/tier1/executor.md
@agents/tier1/qa.md
@agents/tier2/explorer.md
@agents/tier2/implementer.md
@agents/tier2/verifier.md
@agents/tier2/tester.md
@agents/tier2/contract_resolver.md
@agents/tier2/reflector.md
@agents/tier2/evolver.md

## Spawning Pattern

```
Task(
  subagent_type: "Explore",  // or "Plan", or general-purpose
  model: "haiku" | "sonnet" | "opus",
  prompt: "<agent prompt content> + <input file paths>"
)
```

## Workflow State

@workflows/main.yaml
@memory/state/phase.yaml
