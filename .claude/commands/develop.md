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

5. **REFLECTION PHASE**
   - Spawn Reflector agent to capture learnings
   - Merge knowledge updates

## Instructions

1. Read current state from `memory/state/phase.yaml` (create if not exists)
2. Determine current phase (default: REQUIREMENTS)
3. Spawn appropriate agent for current phase
4. Route based on agent output status
5. Update phase state after transitions
6. Checkpoint with user at REQUIREMENTS and ARCHITECTURE completion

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
