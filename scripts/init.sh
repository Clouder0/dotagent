#!/bin/bash
# Initialize a project with dotagent multi-agent workflow system
# Usage: ./dotagent/scripts/init.sh [--force]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTAGENT_DIR="$(dirname "$SCRIPT_DIR")"
PROJECT_ROOT="$(dirname "$DOTAGENT_DIR")"

FORCE=false
if [[ "$1" == "--force" ]]; then
    FORCE=true
fi

echo "============================================"
echo "  Dotagent Multi-Agent Workflow System"
echo "============================================"
echo ""
echo "Project root: $PROJECT_ROOT"
echo "Dotagent dir: $DOTAGENT_DIR"
echo ""

# Create .claude directory structure
echo "Creating .claude directory structure..."
mkdir -p "$PROJECT_ROOT/.claude/commands"
mkdir -p "$PROJECT_ROOT/.claude/skills"
mkdir -p "$PROJECT_ROOT/.claude/agents"

# Symlink shared commands
echo "Setting up shared commands..."
COMMANDS_LINK="$PROJECT_ROOT/.claude/commands/dotagent"
if [[ -L "$COMMANDS_LINK" ]]; then
    rm "$COMMANDS_LINK"
fi
if [[ -e "$COMMANDS_LINK" ]]; then
    echo "  Warning: $COMMANDS_LINK exists but is not a symlink, skipping"
else
    ln -s "../../dotagent/.claude/commands" "$COMMANDS_LINK"
    echo "  Created symlink .claude/commands/dotagent"
fi

# Symlink shared agents
echo "Setting up shared agents..."
AGENTS_LINK="$PROJECT_ROOT/.claude/agents/dotagent"
if [[ -L "$AGENTS_LINK" ]]; then
    rm "$AGENTS_LINK"
fi
if [[ -e "$AGENTS_LINK" ]]; then
    echo "  Warning: $AGENTS_LINK exists but is not a symlink, skipping"
else
    ln -s "../../dotagent/.claude/agents" "$AGENTS_LINK"
    echo "  Created symlink .claude/agents/dotagent"
fi

# Symlink shared skills
echo "Setting up shared skills..."
SKILLS_LINK="$PROJECT_ROOT/.claude/skills/dotagent"
if [[ -L "$SKILLS_LINK" ]]; then
    rm "$SKILLS_LINK"
fi
if [[ -e "$SKILLS_LINK" ]]; then
    echo "  Warning: $SKILLS_LINK exists but is not a symlink, skipping"
else
    ln -s "../../dotagent/.claude/skills" "$SKILLS_LINK"
    echo "  Created symlink .claude/skills/dotagent"
fi

# Copy CLAUDE.md if not exists
if [[ ! -f "$PROJECT_ROOT/CLAUDE.md" ]] || [[ "$FORCE" == true ]]; then
    cp "$DOTAGENT_DIR/CLAUDE.md" "$PROJECT_ROOT/CLAUDE.md"
    echo "Created CLAUDE.md"
else
    echo "Skipped CLAUDE.md (already exists, use --force to overwrite)"
fi

# Create memory directory structure
echo "Setting up memory directories..."
mkdir -p "$PROJECT_ROOT/memory/state"
mkdir -p "$PROJECT_ROOT/memory/reports/designs"
mkdir -p "$PROJECT_ROOT/memory/tasks"
mkdir -p "$PROJECT_ROOT/memory/contracts"
mkdir -p "$PROJECT_ROOT/memory/reflections"
mkdir -p "$PROJECT_ROOT/memory/evolution"
mkdir -p "$PROJECT_ROOT/memory/knowledge/codebase"
mkdir -p "$PROJECT_ROOT/memory/knowledge/decisions"
mkdir -p "$PROJECT_ROOT/memory/knowledge/meta"

# Copy knowledge templates if not exist
if [[ ! -f "$PROJECT_ROOT/memory/knowledge/codebase/architecture.yaml" ]]; then
    cp "$DOTAGENT_DIR/memory/knowledge/codebase/architecture.yaml" "$PROJECT_ROOT/memory/knowledge/codebase/"
    echo "  Created memory/knowledge/codebase/architecture.yaml"
fi
if [[ ! -f "$PROJECT_ROOT/memory/knowledge/codebase/conventions.yaml" ]]; then
    cp "$DOTAGENT_DIR/memory/knowledge/codebase/conventions.yaml" "$PROJECT_ROOT/memory/knowledge/codebase/"
    echo "  Created memory/knowledge/codebase/conventions.yaml"
fi
if [[ ! -f "$PROJECT_ROOT/memory/knowledge/codebase/patterns.yaml" ]]; then
    cp "$DOTAGENT_DIR/memory/knowledge/codebase/patterns.yaml" "$PROJECT_ROOT/memory/knowledge/codebase/"
    echo "  Created memory/knowledge/codebase/patterns.yaml"
fi
if [[ ! -f "$PROJECT_ROOT/memory/knowledge/codebase/gotchas.yaml" ]]; then
    cp "$DOTAGENT_DIR/memory/knowledge/codebase/gotchas.yaml" "$PROJECT_ROOT/memory/knowledge/codebase/"
    echo "  Created memory/knowledge/codebase/gotchas.yaml"
fi

# Create .gitignore additions
echo ""
echo "Suggested .gitignore additions:"
echo "  .claude/settings.local.json"
echo "  memory/state/"
echo "  memory/tasks/"
echo "  memory/reports/"
echo "  memory/contracts/"

echo ""
echo "============================================"
echo "  Setup Complete!"
echo "============================================"
echo ""
echo "Available commands:"
echo "  /dotagent/develop <goal>  - Start full development workflow"
echo "  /dotagent/explore <query> - Quick codebase exploration"
echo "  /dotagent/implement <task> - Quick implementation (small changes)"
echo "  /dotagent/reflect         - Trigger reflection on recent work"
echo "  /dotagent/evolve          - Analyze reflections and improve system"
echo ""
echo "Next steps:"
echo "  1. Edit memory/knowledge/codebase/architecture.yaml"
echo "  2. Edit memory/knowledge/codebase/conventions.yaml"
echo "  3. Run /dotagent/develop to start a development workflow"
echo ""
