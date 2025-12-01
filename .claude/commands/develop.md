---
description: Start a full development workflow with multi-agent orchestration
model: sonnet
---

# Development Workflow

You are initiating the dotagent multi-agent development workflow.

## User Request
$ARGUMENTS

## Your Role

You are the ORCHESTRATOR. Follow the workflow defined in CLAUDE.md:

1. **REQUIREMENTS PHASE**
   - Spawn the PM agent to gather and clarify requirements
   - PM will interact with user and explore codebase
   - Wait for `memory/reports/demand.yaml`
   - Confirm with user before proceeding

2. **ARCHITECTURE PHASE**
   - Based on complexity, spawn 1-3 Architect agents in parallel
   - Each produces a design in `memory/reports/designs/`
   - Spawn Roundtable agent to synthesize and get user approval
   - Wait for `memory/reports/final_design.yaml`

3. **IMPLEMENTATION PHASE**
   - Spawn Executor agent with the execution plan
   - Executor manages parallel implementers and verifiers
   - Wait for `memory/reports/implementation.yaml`

4. **VERIFICATION PHASE**
   - Spawn QA agent for system-level testing
   - Wait for `memory/reports/verification.yaml`
   - If failures: loop back to implementation with feedback

5. **REFLECTION PHASE** (Automatic)
   - Spawn Reflector agent to capture learnings
   - Merge knowledge updates to `memory/knowledge/`
   - No user prompt needed - always runs after verification

6. **EVOLUTION CHECK** (Automatic)
   - Count reflections in `memory/reflections/`
   - If count >= 5: remind user to run `/evolve`
   - Show: "You have {N} reflections accumulated. Consider running /evolve to improve the system."

## Instructions

### Step 0: Check for Resume (CRITICAL)

```
1. Check if memory/state/phase.yaml exists
2. IF exists AND phase_status == "in_progress":
   → This is a RESUME scenario
   → Load Skill(skill: "checkpoint") for recovery guidance
   → Show user:
     "Found interrupted workflow from {started_at}
      Current phase: {current_phase}
      Completed: {completed_phases}
      Resume from {current_phase}? [Y/n]"
   → If user confirms: proceed to resume point
   → If user declines: archive old state, start fresh
3. ELSE:
   → Fresh start, create new phase.yaml
```

### Step 1: Initialize State (Fresh Start Only)

Create `memory/state/phase.yaml`:
```yaml
workflow_id: {generate_uuid}
started_at: {ISO-8601 timestamp}
last_updated: {ISO-8601 timestamp}
current_phase: REQUIREMENTS
phase_status: in_progress
completed_phases: []
user_checkpoints: []
```

### Step 2: Execute Current Phase

1. Read current phase from state
2. Spawn appropriate agent for phase
3. Wait for agent output
4. Validate output file exists
5. Update state:
   - Add to completed_phases
   - Advance current_phase
   - Update last_updated

### Step 3: User Checkpoints

At REQUIREMENTS and ARCHITECTURE completion:
1. Present summary to user
2. Get explicit approval
3. Record in user_checkpoints
4. Only proceed after approval

### Step 4: Handle Failures

If any phase fails:
1. Keep phase_status as in_progress
2. Record error in state
3. Allow retry on next run

## Spawning Reference

Use these exact subagent_type values (lowercase, custom dotagent agents):

```
# Requirements Phase
Task(subagent_type: "pm", model: "sonnet", prompt: "...")

# Architecture Phase
Task(subagent_type: "architect", model: "opus", prompt: "...")  # 1-3 in parallel
Task(subagent_type: "roundtable", model: "opus", prompt: "...")

# Implementation Phase
Task(subagent_type: "executor", model: "sonnet", prompt: "...")

# Verification Phase
Task(subagent_type: "qa", model: "sonnet", prompt: "...")

# Reflection Phase
Task(subagent_type: "reflector", model: "sonnet", prompt: "...")
```

Begin by checking state and spawning the PM agent.
