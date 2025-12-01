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
       Remember: Good evolution includes REMOVING and SIMPLIFYING, not just adding.

       Inputs:
         reflections: memory/reflections/*.yaml
         agents: .claude/agents/*.md
         workflows: workflows/*.yaml
         skills: .claude/skills/*/SKILL.md
         knowledge: memory/knowledge/meta/

       Output: memory/evolution/proposal_{timestamp}.yaml
   )
   ```

3. **Present Proposals by Category**
   - Read the evolution proposal
   - Present summary with net complexity change indicator
   - Group by category:
     * **Removals** - Things to delete (show first - simplification priority)
     * **Consolidations** - Things to merge
     * **Modifications** - Things to simplify/clarify
     * **Additions** - New capabilities (show last)
   - For each proposal, show current vs proposed and ask: "Apply? [y/N]"

4. **Apply Approved Changes**
   - Apply each approved change using evolver's apply mechanism
   - Record in `memory/knowledge/meta/evolution-history.yaml`
   - Archive processed reflections to `memory/reflections/.archive/`

5. **Verify and Report**
   - Check all modified files are valid
   - Report summary: X applied, Y rejected, net complexity change

## Important

- Evolution proposals require human approval
- Prefer simplification over addition
- Changes should be incremental, not rewrites
- Record rationale in evolution history

Begin by checking reflections directory.
