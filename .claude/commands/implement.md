---
description: Quick implementation task without full workflow (for small changes)
model: sonnet
---

# Quick Implementation

Implement a small change without the full development workflow.

## Task
$ARGUMENTS

## When to Use

Use this for:
- Small bug fixes
- Minor feature additions
- Refactoring with clear scope
- Documentation updates

For larger features, use `/develop` instead.

## Process

1. **Assess Scope**
   - If task touches > 3 files or needs design decisions: suggest `/develop`
   - Otherwise proceed with quick implementation

2. **Quick Exploration**
   - Spawn 1-2 explorer agents to understand context
   - Identify files to modify

3. **Implement**
   - Either implement directly (if simple enough)
   - Or spawn single implementer agent

4. **Verify**
   - Run tests for affected code
   - Run lint/typecheck
   - Quick self-review

5. **Reflect**
   - Even for quick tasks, record brief reflection
   - Update knowledge if discoveries made

## Important

- Keep scope focused
- Don't expand into unrelated changes
- If blocked or complex: escalate to full workflow
