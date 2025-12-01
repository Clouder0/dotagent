---
name: build
description: Project-specific build commands. Customize for your project.
allowed-tools: Bash
---

# Build Skill (Project-Specific)

**CUSTOMIZE THIS FILE FOR YOUR PROJECT.**

## Quick Reference

```bash
# TypeScript (bun)
bun run build
bunx tsc

# Python (uv)
uv build
uv run python -m build
```

## Build Commands

### TypeScript/JavaScript (Bun)

```bash
# Build project
bun run build

# Build with TypeScript compiler
bunx tsc

# Build for production
bun run build --production
```

### Python (UV)

```bash
# Build package
uv build

# Build wheel only
uv build --wheel

# Install in development mode
uv pip install -e .
```

## Expected Output

Build should exit with:
- Exit code 0 = Build successful
- Exit code 1 = Build failed

## Pre-Build Checklist

Before building:
1. ✓ All tests pass
2. ✓ No lint errors
3. ✓ No type errors
4. ✓ Dependencies up to date
