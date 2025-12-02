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

# Symlink schemas directory
echo "Setting up schemas..."
SCHEMAS_LINK="$PROJECT_ROOT/schemas"
if [[ -L "$SCHEMAS_LINK" ]]; then
    rm "$SCHEMAS_LINK"
fi
if [[ -e "$SCHEMAS_LINK" ]]; then
    echo "  Warning: $SCHEMAS_LINK exists but is not a symlink, skipping"
else
    ln -s "dotagent/schemas" "$SCHEMAS_LINK"
    echo "  Created symlink schemas -> dotagent/schemas"
fi

# Symlink workflows directory
echo "Setting up workflows..."
WORKFLOWS_LINK="$PROJECT_ROOT/workflows"
if [[ -L "$WORKFLOWS_LINK" ]]; then
    rm "$WORKFLOWS_LINK"
fi
if [[ -e "$WORKFLOWS_LINK" ]]; then
    echo "  Warning: $WORKFLOWS_LINK exists but is not a symlink, skipping"
else
    ln -s "dotagent/workflows" "$WORKFLOWS_LINK"
    echo "  Created symlink workflows -> dotagent/workflows"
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

# Copy workflow history template
if [[ ! -f "$PROJECT_ROOT/memory/knowledge/meta/workflow-history.yaml" ]]; then
    cp "$DOTAGENT_DIR/memory/knowledge/meta/workflow-history.yaml" "$PROJECT_ROOT/memory/knowledge/meta/"
    echo "  Created memory/knowledge/meta/workflow-history.yaml"
fi

# Copy reflections aggregate
if [[ ! -f "$PROJECT_ROOT/memory/reflections/_aggregate.json" ]]; then
    cp "$DOTAGENT_DIR/memory/reflections/_aggregate.json" "$PROJECT_ROOT/memory/reflections/"
    echo "  Created memory/reflections/_aggregate.json"
fi

# Copy .gitkeep files with documentation
echo "Setting up .gitkeep files..."
if [[ ! -f "$PROJECT_ROOT/memory/state/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/state/.gitkeep" "$PROJECT_ROOT/memory/state/"
    echo "  Created memory/state/.gitkeep"
fi
if [[ ! -f "$PROJECT_ROOT/memory/tasks/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/tasks/.gitkeep" "$PROJECT_ROOT/memory/tasks/"
    echo "  Created memory/tasks/.gitkeep"
fi
if [[ ! -f "$PROJECT_ROOT/memory/reports/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/reports/.gitkeep" "$PROJECT_ROOT/memory/reports/"
    echo "  Created memory/reports/.gitkeep"
fi
if [[ ! -f "$PROJECT_ROOT/memory/contracts/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/contracts/.gitkeep" "$PROJECT_ROOT/memory/contracts/"
    echo "  Created memory/contracts/.gitkeep"
fi
if [[ ! -f "$PROJECT_ROOT/memory/reflections/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/reflections/.gitkeep" "$PROJECT_ROOT/memory/reflections/"
    echo "  Created memory/reflections/.gitkeep"
fi
if [[ ! -f "$PROJECT_ROOT/memory/evolution/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/evolution/.gitkeep" "$PROJECT_ROOT/memory/evolution/"
    echo "  Created memory/evolution/.gitkeep"
fi
if [[ ! -f "$PROJECT_ROOT/memory/knowledge/decisions/.gitkeep" ]]; then
    cp "$DOTAGENT_DIR/memory/knowledge/decisions/.gitkeep" "$PROJECT_ROOT/memory/knowledge/decisions/"
    echo "  Created memory/knowledge/decisions/.gitkeep"
fi

# Setup .gitignore
echo "Setting up .gitignore..."
GITIGNORE_ENTRIES="# Claude Code settings
.claude/settings.local.json

# Dotagent symlinks (recreated by init.sh)
.claude/commands/dotagent
.claude/agents/dotagent
.claude/skills/dotagent
schemas
workflows

# Dotagent runtime state (not committed)
memory/state/
memory/tasks/
memory/reports/
memory/contracts/"

if [[ ! -f "$PROJECT_ROOT/.gitignore" ]]; then
    echo "$GITIGNORE_ENTRIES" > "$PROJECT_ROOT/.gitignore"
    echo "  Created .gitignore"
else
    # Check if dotagent entries already exist
    if ! grep -q "Dotagent runtime state" "$PROJECT_ROOT/.gitignore" 2>/dev/null; then
        echo "" >> "$PROJECT_ROOT/.gitignore"
        echo "$GITIGNORE_ENTRIES" >> "$PROJECT_ROOT/.gitignore"
        echo "  Appended dotagent entries to .gitignore"
    else
        echo "  .gitignore already has dotagent entries"
    fi
fi

echo ""
echo "============================================"
echo "  Setup Complete!"
echo "============================================"
echo ""
echo "Project structure:"
echo "  .claude/"
echo "    ├── commands/dotagent -> ../../dotagent/.claude/commands"
echo "    ├── agents/dotagent   -> ../../dotagent/.claude/agents"
echo "    └── skills/dotagent   -> ../../dotagent/.claude/skills"
echo "  schemas/   -> dotagent/schemas"
echo "  workflows/ -> dotagent/workflows"
echo "  memory/"
echo "    ├── state/        # Workflow state (gitignored)"
echo "    ├── reports/      # Phase outputs (gitignored)"
echo "    ├── tasks/        # Task workspaces (gitignored)"
echo "    ├── contracts/    # Runtime contracts (gitignored)"
echo "    ├── reflections/  # Task learnings"
echo "    ├── evolution/    # Evolution proposals"
echo "    └── knowledge/    # Persistent knowledge"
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
