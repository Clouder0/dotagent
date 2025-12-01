---
name: spawn-parallel
description: Pattern for spawning parallel subagents efficiently. Use when you need multiple independent tasks done concurrently.
allowed-tools: Task
---

# Spawn Parallel Skill

Pattern for spawning and coordinating parallel subagents.

## When to Load This Skill

- You have multiple independent tasks
- Tasks don't depend on each other's output
- You want to maximize concurrency

## Spawning Pattern

### 1. Identify Independent Tasks
Tasks are independent if:
- No data dependencies between them
- No file conflicts (different files or read-only)
- Can complete in any order

### 2. Prepare Contexts
Each subagent needs minimal, focused context:
```yaml
# Per-agent input
task:
  id: unique_id
  description: specific task
context_files: [only relevant files]
boundaries:
  owns: [files this agent can modify]
  reads: [files for reference]
output_path: memory/tasks/{id}/output.yaml
```

### 3. Spawn All at Once
Use multiple Task calls in single response:
```
Task(subagent_type: "implementer", model: "sonnet", prompt: "Task 1...")
Task(subagent_type: "implementer", model: "sonnet", prompt: "Task 2...")
Task(subagent_type: "implementer", model: "sonnet", prompt: "Task 3...")
```

### 4. Collect and Validate
After all complete:
- Check each output file exists
- Validate against schema
- Handle failures (retry or escalate)

## Coordination Rules

### Prevent Conflicts
- Define clear file ownership per agent
- Use contracts for shared interfaces
- Read-only access to shared resources

### Handle Failures
- Individual failure doesn't fail others
- Retry failed agent with feedback
- Escalate if repeated failures

## Example: Parallel Explorers

```
Task(
  subagent_type: "explorer", model: "haiku",
  prompt: "Explore authentication code..."
)
Task(
  subagent_type: "explorer", model: "haiku",
  prompt: "Explore API routes..."
)
Task(
  subagent_type: "explorer", model: "haiku",
  prompt: "Explore database models..."
)
```

All run concurrently, results collected when all complete.
