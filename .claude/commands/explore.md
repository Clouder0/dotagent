---
description: Quick codebase exploration using parallel explorer agents
model: haiku
---

# Codebase Exploration

Explore the codebase to answer a question or understand a topic.

## Query
$ARGUMENTS

## Your Role

Use parallel explorer agents to quickly gather information about the codebase.

## Process

1. **Decompose Query**
   - Break the query into 2-4 independent exploration tasks
   - Each task should focus on a specific aspect

2. **Spawn Parallel Explorers**
   ```
   Task(
     subagent_type: "explorer",
     model: "haiku",
     prompt: |
       Find information about: {specific aspect}
       Focus areas: {hints}

       Return structured summary with:
       - findings (location, relevance, summary)
       - patterns observed
       - related areas
       - gaps
   )
   ```

3. **Synthesize Results**
   - Combine explorer outputs
   - Identify patterns across findings
   - Present coherent answer to user

4. **Update Knowledge**
   - If significant discoveries: update `memory/knowledge/codebase/`
   - Record architectural insights

## Important

- Explorers are read-only and fast
- Use parallel spawning for independent areas
- Synthesize into actionable insights
