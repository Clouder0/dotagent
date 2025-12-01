---
description: Trigger reflection on recent work to capture learnings
model: sonnet
---

# Manual Reflection

Trigger a reflection on recent work to capture learnings.

## Context
$ARGUMENTS

## Your Role

Spawn the Reflector agent to analyze recent work and extract learnings.

## Process

1. **Identify Scope**
   - If task_id provided: reflect on that specific task
   - If no task_id: reflect on most recent work

2. **Gather Artifacts**
   - Find relevant reports in `memory/reports/`
   - Find relevant task outputs in `memory/tasks/`
   - Identify what was accomplished

3. **Spawn Reflector**
   ```
   Task(
     subagent_type: "reflector",
     model: "sonnet",
     prompt: |
       Analyze the following completed work:
       {artifacts}

       Extract:
       - What worked well
       - What failed or struggled
       - Patterns noticed
       - Knowledge discovered
       - Evolution proposals

       Output: memory/reflections/{task_id}.yaml
   )
   ```

4. **Process Outputs**
   - Read reflection output
   - Merge knowledge_updates to appropriate files
   - Check if evolution trigger threshold reached

## Important

- Reflection improves the system over time
- Be honest about failures
- Knowledge updates should be merged promptly
