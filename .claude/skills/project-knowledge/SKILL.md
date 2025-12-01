---
name: project-knowledge
description: Load project architecture and structure knowledge. Use when you need to understand how this project is organized.
allowed-tools: Read
---

# Project Knowledge Skill

Understanding project architecture and structure.

## When to Load This Skill

- Starting work on this project
- Making architectural decisions
- Understanding how components connect

## Knowledge Files

Load these as needed:

### Architecture
@memory/knowledge/codebase/architecture.yaml

### Conventions
@memory/knowledge/codebase/conventions.yaml

### Patterns
@memory/knowledge/codebase/patterns.yaml

### Gotchas
@memory/knowledge/codebase/gotchas.yaml

## How to Use

1. Read the relevant knowledge file for your task
2. Follow patterns and conventions described
3. Update knowledge if you discover new information

## Updating Knowledge

When you discover something new:
```yaml
knowledge_updates:
  - category: codebase
    content: "Discovery description"
    confidence: certain | likely | uncertain
```

These updates are merged after task completion.
