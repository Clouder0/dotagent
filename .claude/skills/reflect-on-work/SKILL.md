---
name: reflect-on-work
description: Pattern for producing quality reflections after completing work. Required for all agent outputs.
allowed-tools: Read
---

# Reflect on Work Skill

Pattern for producing quality reflections.

## When to Load This Skill

- You are completing any task
- You need to produce the mandatory reflection fields
- You want to contribute to system evolution

## Required Output Fields

EVERY agent output MUST include:

```yaml
knowledge_updates:
  - category: codebase | convention | decision | gotcha
    content: "What you learned"
    confidence: certain | likely | uncertain

reflection:
  what_worked: [string]
  what_failed: [string]
  patterns_noticed: [string]
```

## Knowledge Updates

### Categories

- **codebase**: Discovered structure, components, data flow
- **convention**: Coding style, patterns, naming
- **decision**: Design choice and rationale
- **gotcha**: Pitfall, workaround, non-obvious behavior

### Confidence Levels

- **certain**: Verified, tested, documented
- **likely**: Strong evidence but not verified
- **uncertain**: Observed but needs confirmation

### Examples

```yaml
knowledge_updates:
  - category: convention
    content: "Project uses barrel exports in each directory"
    confidence: certain

  - category: gotcha
    content: "Must call init() before using AuthService"
    confidence: certain

  - category: codebase
    content: "API routes follow /api/v1/{resource} pattern"
    confidence: likely
```

## Reflection Fields

### what_worked
- Strategies that succeeded
- Tools that helped
- Approaches worth repeating

### what_failed
- Strategies that didn't work
- Time wasted on wrong approaches
- Issues encountered

### patterns_noticed
- Repeated sequences (skill candidates)
- Common patterns in codebase
- Workflow improvements

### Example

```yaml
reflection:
  what_worked:
    - "Parallel explorers found context quickly"
    - "Starting with types helped structure code"
  what_failed:
    - "Initial approach missed edge case"
    - "Spent time on wrong file before exploring"
  patterns_noticed:
    - "Error handling always uses Result type"
    - "Tests colocated with source files"
```

## Principles

- **Be honest** - Report failures, they're valuable
- **Be specific** - Actionable insights, not vague
- **Be brief** - Concise, not exhaustive
