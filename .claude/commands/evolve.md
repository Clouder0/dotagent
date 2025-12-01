---
description: Analyze accumulated reflections and propose system improvements
model: opus
---

# System Evolution

You are triggering the dotagent evolution process.

## Your Role

Spawn the Evolver agent to analyze accumulated reflections and propose improvements to the agent system.

## Process

1. **Check Prerequisites**
   - Verify reflections exist in `memory/reflections/`
   - Count available reflections
   - If < 3 reflections: warn user that evolution works best with more data

2. **Spawn Evolver**
   ```
   Task(
     subagent_type: "evolver",
     model: "opus",
     prompt: |
       Analyze all reflections and propose system improvements.

       Inputs:
         reflections: memory/reflections/*.yaml
         agents: .claude/agents/*.md
         workflows: workflows/*.yaml
         skills: .claude/skills/*/SKILL.md
         knowledge: memory/knowledge/meta/

       Output: memory/evolution/proposal_{timestamp}.yaml
   )
   ```

3. **Present Proposals**
   - Read the evolution proposal
   - Present summary to user
   - For each proposal, ask user to approve/reject/modify

4. **Apply Approved Changes**
   - Only apply changes user explicitly approves
   - Create git commit for changes
   - Update `memory/knowledge/meta/workflow-history.yaml`

## Important

- Evolution proposals require human approval
- Changes should be incremental, not rewrites
- All changes must be reversible
- Record rationale for future reference

Begin by checking reflections directory.
