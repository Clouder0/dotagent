---
name: verify-output
description: Pattern for verifying your output matches required schema before completing. Use before writing final output to ensure validity.
allowed-tools: Read, Bash
---

# Verify Output Skill

Pattern for ensuring outputs match required schemas using automated validation.

## When to Use

- Before writing final output file
- After completing a task
- When producing structured YAML output

## Quick Reference

**Validate before writing:**
```bash
# Using validation script
./scripts/validate.sh <schema_name> <file_path>

# Direct command (uvx)
uvx check-jsonschema --schemafile schemas/<name>.schema.yaml <file>

# Direct command (bunx + yq)
yq -o=json <file> | bunx ajv-cli validate -s <(yq -o=json schemas/<name>.schema.yaml) -d /dev/stdin
```

## Available Schemas

| Schema | Used By | Output Path |
|--------|---------|-------------|
| `demand` | PM | `memory/reports/demand.yaml` |
| `design` | Architect | `memory/reports/designs/*.yaml` |
| `task-output` | Implementer | `memory/tasks/*/output.yaml` |
| `verification` | Verifier | `memory/tasks/*/verification.yaml` |
| `reflection` | Reflector | `memory/reflections/*.yaml` |
| `evolution-proposal` | Evolver | `memory/evolution/*.yaml` |
| `contract` | Executor | `memory/contracts/*.yaml` |

## Validation Process

### Step 1: Determine Your Schema

Based on your agent role:
```
PM agent          → demand.schema.yaml
Architect agent   → design.schema.yaml
Implementer agent → task-output.schema.yaml
Verifier agent    → verification.schema.yaml
Reflector agent   → reflection.schema.yaml
Evolver agent     → evolution-proposal.schema.yaml
```

### Step 2: Write Output to Temp Location

```bash
# Write to temp file first
Write(memory/tasks/{id}/output.yaml.tmp, content)
```

### Step 3: Validate

```bash
# Run validation
./scripts/validate.sh task-output memory/tasks/{id}/output.yaml.tmp
```

### Step 4: If Valid, Move to Final Location

```bash
# Only if validation passes
mv memory/tasks/{id}/output.yaml.tmp memory/tasks/{id}/output.yaml
```

### Step 5: If Invalid, Fix and Retry

Common validation errors and fixes:

| Error | Fix |
|-------|-----|
| `'X' is a required property` | Add the missing field |
| `'Y' is not one of ['a', 'b']` | Use valid enum value |
| `'Z' is not of type 'array'` | Wrap value in array: `[value]` |
| `Additional properties not allowed` | Remove extra fields |

## Mandatory Fields (All Agents)

Every output MUST include:

```yaml
knowledge_updates:
  - category: codebase | convention | decision | gotcha
    content: string
    confidence: certain | likely | uncertain
# OR empty array if no updates:
knowledge_updates: []

reflection:
  what_worked:
    - string
  what_failed:
    - string
  patterns_noticed:
    - string
```

## Inline Validation (No Script)

If you can't use the script, validate inline:

```bash
# Check with uvx (recommended)
uvx check-jsonschema \
  --schemafile schemas/task-output.schema.yaml \
  memory/tasks/task-001/output.yaml

# Exit code 0 = valid, non-zero = invalid
```

## Pre-Write Validation Pattern

Recommended pattern for agents:

```
1. Construct output object in memory
2. Write to {output_path}.tmp
3. Run: ./scripts/validate.sh {schema} {output_path}.tmp
4. IF validation passes:
     → mv {output_path}.tmp {output_path}
     → Log: "Output validated and written"
5. ELSE:
     → Read validation errors
     → Fix output object
     → Retry from step 2
     → Max 3 retries, then report validation failure
```

## Common Mistakes

- Forgetting `knowledge_updates` (even if empty array)
- Forgetting `reflection` fields
- Using invalid enum values (check schema for allowed values)
- Missing required nested fields
- Wrong type (string instead of array, etc.)

## Principles

1. **Validate before write** - Never output invalid data
2. **Schema is law** - Missing fields = rejection by executor
3. **Empty is valid** - `knowledge_updates: []` is okay
4. **Fail fast** - Catch errors before they propagate
