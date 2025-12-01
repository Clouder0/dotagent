---
name: verify-output
description: Pattern for verifying your output matches required schema before completing. Use before writing final output to ensure validity.
allowed-tools: Read
---

# Verify Output Skill

Pattern for ensuring outputs match required schemas.

## When to Use

- Before writing final output file
- After completing a task
- When producing structured YAML output

## Process

### 1. Load Relevant Schema
Reference the schema for your output type:
@schemas/demand.schema.yaml
@schemas/design.schema.yaml
@schemas/task-output.schema.yaml
@schemas/verification.schema.yaml
@schemas/reflection.schema.yaml

### 2. Check Required Fields
Every output MUST include:
```yaml
knowledge_updates:
  - category: codebase | convention | decision | gotcha
    content: string
    confidence: certain | likely | uncertain

reflection:
  what_worked: [string]
  what_failed: [string]
  patterns_noticed: [string]
```

### 3. Validate Structure
- All required fields present?
- Enum values valid?
- Arrays non-empty where required?
- Types correct?

### 4. Fix Before Writing
If validation fails:
- Add missing fields
- Correct invalid values
- Ensure completeness

## Common Mistakes

- Forgetting `knowledge_updates` (even if empty array)
- Forgetting `reflection` fields
- Using invalid enum values
- Missing required nested fields

## Principles

- **Validate before write** - Don't output invalid data
- **Schema is law** - Missing fields = rejection
- **Empty is valid** - `knowledge_updates: []` is okay
